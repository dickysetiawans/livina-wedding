package app

import (
	"context"
	"crypto/rand"
	"crypto/subtle"
	"encoding/json"
	"golang.org/x/crypto/argon2"
	"net/http"
	"strings"
)

func passwordOK(p string) bool {
	letter, digit := false, false
	for _, c := range p {
		if (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') {
			letter = true
		}
		if c >= '0' && c <= '9' {
			digit = true
		}
	}
	return len(p) >= 12 && len(p) <= 1024 && letter && digit
}
func passwordHash(p string) ([]byte, []byte, error) {
	salt := make([]byte, 16)
	if _, e := rand.Read(salt); e != nil {
		return nil, nil, e
	}
	return salt, argon2.IDKey([]byte(p), salt, 3, 64*1024, 2, 32), nil
}
func passwordMatches(p string, salt, hash []byte) bool {
	if len(p) > 1024 || len(salt) != 16 || len(hash) != 32 {
		return false
	}
	got := argon2.IDKey([]byte(p), salt, 3, 64*1024, 2, 32)
	return subtle.ConstantTimeCompare(got, hash) == 1
}
func (s *Server) credentials(ctx context.Context, email, password string) (string, bool) {
	var uid string
	salt, hash := make([]byte, 16), make([]byte, 32)
	e := s.DB.QueryRow(ctx, `SELECT u.id::text,c.salt,c.password_hash FROM auth.users u JOIN go_backend.credentials c ON c.user_id=u.id WHERE lower(u.email)=$1`, email).Scan(&uid, &salt, &hash)
	ok := passwordMatches(password, salt, hash)
	return uid, e == nil && ok
}
func (s *Server) rate(ctx context.Context, email, ip string) error {
	b, e := s.query(ctx, "", "service_role", "SELECT organizer.take_login_attempt($1,$2)", digest("account:"+email), digest("ip:"+ip))
	if e != nil {
		return e
	}
	var result struct {
		Blocked bool `json:"blocked"`
	}
	if e = json.Unmarshal(b, &result); e != nil {
		return e
	}
	if result.Blocked {
		return fail(429, "RATE_LIMIT")
	}
	return nil
}
func (s *Server) login(w http.ResponseWriter, r *http.Request, input map[string]any) error {
	email, password := strings.ToLower(strings.TrimSpace(str(input, "email"))), str(input, "password")
	if len(email) > 254 || !strings.Contains(email, "@") || len(password) == 0 || len(password) > 1024 {
		return fail(422, "VALIDATION")
	}
	ip := clientIP(r)
	if e := s.rate(r.Context(), email, ip); e != nil {
		return e
	}
	select {
	case s.LoginSlots <- struct{}{}:
		defer func() { <-s.LoginSlots }()
	default:
		return fail(429, "RATE_LIMIT")
	}
	uid, ok := s.credentials(r.Context(), email, password)
	_, _ = s.query(r.Context(), "", "service_role", "SELECT to_jsonb(organizer.record_login_result($1,$2,$3))", digest("account:"+email), digest("ip:"+ip), ok)
	if !ok {
		return fail(401, "AUTH_REJECTED")
	}
	context, e := s.context(r.Context(), uid)
	if e != nil {
		return e
	}
	if string(context) == "null" {
		return fail(403, "ACCOUNT_ACCESS_UNAVAILABLE")
	}
	session, e := s.newSession(r.Context(), uid)
	if e != nil {
		return e
	}
	write(w, 200, map[string]any{"session": session, "context": context})
	return nil
}
func (s *Server) newSession(ctx context.Context, uid string) (map[string]any, error) {
	access, refresh := token(), token()
	_, e := s.DB.Exec(ctx, `INSERT INTO go_backend.sessions(access_hash,refresh_hash,user_id,expires_at,refresh_expires_at) VALUES($1,$2,$3,now()+interval '1 hour',now()+interval '7 days')`, digest(access), digest(refresh), uid)
	return map[string]any{"access_token": access, "refresh_token": refresh, "expires_in": 3600, "token_type": "bearer"}, e
}
func (s *Server) auth(w http.ResponseWriter, r *http.Request) error {
	if r.URL.Path == "/auth/v1/token" && r.Method == "POST" && r.URL.Query().Get("grant_type") == "refresh_token" {
		var input map[string]any
		if e := decode(r, &input); e != nil {
			return e
		}
		refresh := str(input, "refresh_token")
		if len(refresh) < 32 || len(refresh) > 8192 {
			return fail(401, "AUTH_REJECTED")
		}
		tx, e := s.tx(r.Context(), "", "service_role")
		if e != nil {
			return e
		}
		defer tx.Rollback(r.Context())
		var uid string
		e = tx.QueryRow(r.Context(), `DELETE FROM go_backend.sessions s USING organizer.users u,organizer.roles r WHERE refresh_hash=$1 AND refresh_expires_at>now() AND NOT s.invited AND u.id=s.user_id AND u.is_active AND r.id=u.role_id AND r.is_active RETURNING s.user_id::text`, digest(refresh)).Scan(&uid)
		if e != nil {
			return fail(401, "AUTH_REJECTED")
		}
		access, next := token(), token()
		_, e = tx.Exec(r.Context(), `INSERT INTO go_backend.sessions VALUES($1,$2,$3,now()+interval '1 hour',now()+interval '7 days')`, digest(access), digest(next), uid)
		if e != nil {
			return e
		}
		if e = tx.Commit(r.Context()); e != nil {
			return e
		}
		write(w, 200, map[string]any{"access_token": access, "refresh_token": next, "expires_in": 3600, "token_type": "bearer"})
		return nil
	}
	uid, e := s.identity(r)
	if e != nil {
		return e
	}
	switch {
	case r.URL.Path == "/auth/v1/user" && r.Method == "PUT":
		return s.activate(w, r, uid)
	case r.URL.Path == "/auth/v1/user" && r.Method == "GET":
		var email string
		e = s.DB.QueryRow(r.Context(), "SELECT email FROM auth.users WHERE id=$1", uid).Scan(&email)
		if e == nil {
			write(w, 200, map[string]string{"id": uid, "email": email})
		}
		return e
	case r.URL.Path == "/auth/v1/logout" && r.Method == "POST":
		_, e = s.DB.Exec(r.Context(), "DELETE FROM go_backend.sessions WHERE access_hash=$1", digest(strings.TrimPrefix(r.Header.Get("Authorization"), "Bearer ")))
		if e == nil {
			write(w, 200, map[string]bool{"ok": true})
		}
		return e
	default:
		return fail(404, "NOT_FOUND")
	}
}
func (s *Server) actions(w http.ResponseWriter, r *http.Request) error {
	var input map[string]any
	if e := decode(r, &input); e != nil {
		return e
	}
	if str(input, "action") == "login" {
		return s.login(w, r, input)
	}
	uid, e := s.identity(r)
	if e != nil {
		return e
	}
	switch str(input, "action") {
	case "create-user":
		return s.createUser(w, r, uid, input)
	case "change-password", "reset-password":
		return s.changePassword(w, r, uid, input)
	case "upload", "upload-photo", "upload-video", "finish-photo", "finish-video", "delete-media", "media-url":
		return s.mediaAction(w, r, uid, input)
	default:
		return fail(422, "VALIDATION")
	}
}
func (s *Server) changePassword(w http.ResponseWriter, r *http.Request, uid string, input map[string]any) error {
	reset := str(input, "action") == "reset-password"
	target := uid
	if reset {
		target = str(input, "user_id")
		if !s.admin(r.Context(), uid) || !uuid.MatchString(target) || target == uid {
			return fail(403, "FORBIDDEN")
		}
	}
	password, current := str(input, "password"), str(input, "current_password")
	if !passwordOK(password) || current == "" || len(current) > 1024 || password == current {
		return fail(422, "PASSWORD_INVALID")
	}
	var email string
	if e := s.DB.QueryRow(r.Context(), "SELECT email FROM auth.users WHERE id=$1", uid).Scan(&email); e != nil {
		return e
	}
	ip := clientIP(r)
	if e := s.rate(r.Context(), email, ip); e != nil {
		return e
	}
	select {
	case s.LoginSlots <- struct{}{}:
		defer func() { <-s.LoginSlots }()
	default:
		return fail(429, "RATE_LIMIT")
	}
	_, ok := s.credentials(r.Context(), email, current)
	if !ok {
		return fail(401, "AUTH_REJECTED")
	}
	salt, hash, e := passwordHash(password)
	if e != nil {
		return e
	}
	tx, e := s.tx(r.Context(), uid, "service_role")
	if e != nil {
		return e
	}
	defer tx.Rollback(r.Context())
	tag, e := tx.Exec(r.Context(), "INSERT INTO go_backend.credentials(user_id,salt,password_hash) SELECT id,$1,$2 FROM organizer.users WHERE id=$3 ON CONFLICT(user_id) DO UPDATE SET salt=excluded.salt,password_hash=excluded.password_hash", salt, hash, target)
	if e != nil {
		return e
	}
	if tag.RowsAffected() != 1 {
		return fail(404, "NOT_FOUND")
	}
	if _, e = tx.Exec(r.Context(), "DELETE FROM go_backend.sessions WHERE user_id=$1", target); e != nil {
		return e
	}
	if e = tx.Commit(r.Context()); e != nil {
		return e
	}
	write(w, 200, map[string]bool{"ok": true, "sign_out": !reset})
	return nil
}
