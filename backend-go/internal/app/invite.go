package app

import (
	"context"
	"crypto/tls"
	"fmt"
	"net"
	"net/http"
	"net/mail"
	"net/smtp"
	"net/url"
	"os"
	"strings"
	"time"
)

func (s *Server) createUser(w http.ResponseWriter, r *http.Request, uid string, input map[string]any) error {
	if !s.admin(r.Context(), uid) {
		return fail(403, "FORBIDDEN")
	}
	email := strings.ToLower(strings.TrimSpace(str(input, "email")))
	name, role := strings.TrimSpace(str(input, "name")), str(input, "role_id")
	parsed, err := mail.ParseAddress(email)
	if err != nil || parsed.Address != email || len(email) > 254 || name == "" || len(name) > 150 || !uuid.MatchString(role) {
		return fail(422, "VALIDATION")
	}
	existing := str(input, "auth_user_id")
	if existing != "" && !uuid.MatchString(existing) {
		return fail(422, "VALIDATION")
	}
	if existing == "" && (os.Getenv("SMTP_ADDR") == "" || !s.Allowed[os.Getenv("FRONTEND_URL")]) {
		return fail(503, "INVITE_EMAIL_NOT_CONFIGURED")
	}
	t, e := s.tx(r.Context(), uid, "service_role")
	if e != nil {
		return e
	}
	defer t.Rollback(r.Context())
	id := existing
	if id == "" {
		id = newID()
		_, e = t.Exec(r.Context(), "INSERT INTO auth.users(id,email) VALUES($1,$2)", id, email)
	} else {
		var matches bool
		e = t.QueryRow(r.Context(), "SELECT lower(email)=$1 FROM auth.users WHERE id=$2", email, id).Scan(&matches)
		if e == nil && !matches {
			return fail(422, "VALIDATION")
		}
	}
	if e != nil {
		return e
	}
	active := true
	if v, ok := input["is_active"].(bool); ok {
		active = v
	}
	var phone any
	if v := str(input, "phone"); v != "" {
		phone = v
	}
	_, e = t.Exec(r.Context(), "INSERT INTO organizer.users(id,role_id,name,email,phone,is_active) VALUES($1,$2,$3,$4,$5,$6)", id, role, name, email, phone, active)
	if e != nil {
		return e
	}
	if existing == "" {
		access, refresh := token(), token()
		_, e = t.Exec(r.Context(), `INSERT INTO go_backend.sessions(access_hash,refresh_hash,user_id,expires_at,refresh_expires_at,invited) VALUES($1,$2,$3,now()+interval '24 hours',now()+interval '24 hours',true)`, digest(access), digest(refresh), id)
		if e != nil {
			return e
		}
		link := os.Getenv("FRONTEND_URL") + "/admin/accept-invite#" + url.Values{"access_token": {access}, "refresh_token": {refresh}}.Encode()
		if e = sendInvite(r.Context(), email, link); e != nil {
			return fail(503, "INVITE_EMAIL_UNAVAILABLE")
		}
	}
	if e = t.Commit(r.Context()); e != nil {
		return e
	}
	write(w, 201, map[string]string{"auth_user_id": id, "message": "Pengguna berhasil ditambahkan"})
	return nil
}
func sendInvite(ctx context.Context, to, link string) error {
	addr, from := os.Getenv("SMTP_ADDR"), os.Getenv("SMTP_FROM")
	parsed, e := mail.ParseAddress(from)
	if e != nil {
		return e
	}
	host, port, e := net.SplitHostPort(addr)
	if e != nil {
		return e
	}
	dial := net.Dialer{Timeout: 10 * time.Second}
	conn, e := dial.DialContext(ctx, "tcp", addr)
	if e != nil {
		return e
	}
	defer conn.Close()
	_ = conn.SetDeadline(time.Now().Add(15 * time.Second))
	tlsConfig := &tls.Config{ServerName: host, MinVersion: tls.VersionTLS12}
	if port == "465" {
		secured := tls.Client(conn, tlsConfig)
		if e = secured.HandshakeContext(ctx); e != nil {
			return e
		}
		conn = secured
	}
	client, e := smtp.NewClient(conn, host)
	if e != nil {
		return e
	}
	defer client.Close()
	if port != "465" {
		if e = client.StartTLS(tlsConfig); e != nil {
			return e
		}
	}
	if user := os.Getenv("SMTP_USER"); user != "" {
		if e = client.Auth(smtp.PlainAuth("", user, os.Getenv("SMTP_PASSWORD"), host)); e != nil {
			return e
		}
	}
	if e = client.Mail(parsed.Address); e != nil {
		return e
	}
	if e = client.Rcpt(to); e != nil {
		return e
	}
	writer, e := client.Data()
	if e != nil {
		return e
	}
	_, e = fmt.Fprintf(writer, "From: %s\r\nTo: %s\r\nSubject: Undangan akun Livina Wedding\r\nMIME-Version: 1.0\r\nContent-Type: text/plain; charset=UTF-8\r\n\r\nBuka tautan berikut untuk mengatur password akun Livina Wedding. Berlaku 24 jam.\r\n\r\n%s\r\n", parsed.Address, to, link)
	if e != nil {
		return e
	}
	if e = writer.Close(); e != nil {
		return e
	}
	return client.Quit()
}
func (s *Server) activate(w http.ResponseWriter, r *http.Request, uid string) error {
	var input map[string]any
	if e := decode(r, &input); e != nil {
		return e
	}
	password := str(input, "password")
	if !passwordOK(password) {
		return fail(422, "PASSWORD_INVALID")
	}
	select {
	case s.LoginSlots <- struct{}{}:
		defer func() { <-s.LoginSlots }()
	default:
		return fail(429, "RATE_LIMIT")
	}
	salt, hash, e := passwordHash(password)
	if e != nil {
		return e
	}
	t, e := s.tx(r.Context(), uid, "service_role")
	if e != nil {
		return e
	}
	defer t.Rollback(r.Context())
	var invited bool
	e = t.QueryRow(r.Context(), "SELECT invited FROM go_backend.sessions WHERE access_hash=$1 AND user_id=$2 AND expires_at>now() FOR UPDATE", digest(strings.TrimPrefix(r.Header.Get("Authorization"), "Bearer ")), uid).Scan(&invited)
	if e != nil || !invited {
		return fail(403, "FORBIDDEN")
	}
	_, e = t.Exec(r.Context(), "INSERT INTO go_backend.credentials VALUES($1,$2,$3)", uid, salt, hash)
	if e != nil {
		return e
	}
	_, e = t.Exec(r.Context(), "UPDATE go_backend.sessions SET invited=false,expires_at=now()+interval '1 hour',refresh_expires_at=now()+interval '7 days' WHERE user_id=$1", uid)
	if e != nil {
		return e
	}
	if e = t.Commit(r.Context()); e != nil {
		return e
	}
	write(w, 200, map[string]string{"id": uid})
	return nil
}
