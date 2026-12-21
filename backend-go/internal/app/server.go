package app

import (
	"context"
	"crypto/rand"
	"crypto/sha256"
	_ "embed"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgconn"
	"github.com/jackc/pgx/v5/pgxpool"
	"io"
	"log/slog"
	"net"
	"net/http"
	"net/netip"
	"net/url"
	"os"
	"os/exec"
	"os/signal"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

//go:embed modules.json
var manifest []byte
var identifier = regexp.MustCompile(`^[a-z_][a-z0-9_]*$`)
var uuid = regexp.MustCompile(`^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$`)

type module struct {
	Key        string   `json:"key"`
	Permission string   `json:"permission"`
	AdminOnly  bool     `json:"adminOnly"`
	Fields     []string `json:"fields"`
}
type Server struct {
	DB         *pgxpool.Pool
	Origin     string
	Media      string
	Allowed    map[string]bool
	Modules    map[string]module
	LoginSlots chan struct{}
	MediaSlots chan struct{}
}
type apiError struct {
	Status int
	Code   string
}

func (e apiError) Error() string         { return e.Code }
func fail(status int, code string) error { return apiError{status, code} }
func token() string {
	b := make([]byte, 32)
	if _, e := rand.Read(b); e != nil {
		panic(e)
	}
	return base64.RawURLEncoding.EncodeToString(b)
}
func digest(v string) string { vhash := sha256.Sum256([]byte(v)); return hex.EncodeToString(vhash[:]) }
func newID() string {
	var b [16]byte
	if _, e := rand.Read(b[:]); e != nil {
		panic(e)
	}
	b[6] = (b[6] & 15) | 64
	b[8] = (b[8] & 63) | 128
	return fmt.Sprintf("%x-%x-%x-%x-%x", b[0:4], b[4:6], b[6:8], b[8:10], b[10:16])
}
func write(w http.ResponseWriter, status int, v any) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	_ = json.NewEncoder(w).Encode(v)
}
func report(w http.ResponseWriter, e error) {
	status, code := 500, "INTERNAL_ERROR"
	var a apiError
	var p *pgconn.PgError
	if errors.As(e, &a) {
		status, code = a.Status, a.Code
	} else if errors.As(e, &p) {
		code = p.Code
		status = 422
		if p.Code == "42501" {
			status = 403
		}
		if p.Code == "23505" {
			status = 409
		}
		if p.Code == "23503" {
			status = 409
		}
		slog.Warn("database request rejected", "code", p.Code)
	} else {
		slog.Error("request failed", "type", fmt.Sprintf("%T", e))
	}
	write(w, status, map[string]string{"code": code, "message": "Permintaan belum dapat diproses"})
}
func decode(r *http.Request, v any) error {
	r.Body = http.MaxBytesReader(nil, r.Body, 131072)
	d := json.NewDecoder(r.Body)
	if e := d.Decode(v); e != nil {
		return fail(422, "VALIDATION")
	}
	if e := d.Decode(new(any)); e != io.EOF {
		return fail(422, "VALIDATION")
	}
	return nil
}
func str(m map[string]any, k string) string { v, _ := m[k].(string); return v }
func (s *Server) tx(ctx context.Context, uid, role string) (pgx.Tx, error) {
	t, e := s.DB.Begin(ctx)
	if e != nil {
		return nil, e
	}
	if role != "anon" && role != "authenticated" && role != "service_role" {
		_ = t.Rollback(ctx)
		return nil, fail(403, "FORBIDDEN")
	}
	if _, e = t.Exec(ctx, "SET LOCAL ROLE "+role); e == nil {
		_, e = t.Exec(ctx, "SELECT set_config('request.jwt.claim.sub',$1,true)", uid)
	}
	if e == nil {
		_, e = t.Exec(ctx, "SET LOCAL statement_timeout='15s'; SET LOCAL lock_timeout='5s'")
	}
	if e != nil {
		_ = t.Rollback(ctx)
		return nil, e
	}
	return t, nil
}
func (s *Server) query(ctx context.Context, uid, role, sql string, args ...any) (json.RawMessage, error) {
	t, e := s.tx(ctx, uid, role)
	if e != nil {
		return nil, e
	}
	defer t.Rollback(ctx)
	var data []byte
	e = t.QueryRow(ctx, sql, args...).Scan(&data)
	if e != nil {
		return nil, e
	}
	if e = t.Commit(ctx); e != nil {
		return nil, e
	}
	if data == nil {
		data = []byte("null")
	}
	return data, nil
}
func (s *Server) context(ctx context.Context, uid string) (json.RawMessage, error) {
	return s.query(ctx, uid, "authenticated", "SELECT organizer.session_context()")
}
func (s *Server) identity(r *http.Request) (string, error) {
	bearer := strings.TrimPrefix(r.Header.Get("Authorization"), "Bearer ")
	if bearer == "" || len(bearer) > 8192 {
		return "", fail(401, "AUTH_REJECTED")
	}
	var value struct {
		ID      string `json:"id"`
		Invited bool   `json:"invited"`
	}
	data, e := s.query(r.Context(), "", "service_role", `SELECT jsonb_build_object('id',s.user_id,'invited',s.invited) FROM go_backend.sessions s JOIN organizer.users u ON u.id=s.user_id JOIN organizer.roles r ON r.id=u.role_id WHERE access_hash=$1 AND expires_at>now() AND u.is_active AND r.is_active`, digest(bearer))
	if e != nil || json.Unmarshal(data, &value) != nil || value.ID == "" {
		return "", fail(401, "AUTH_REJECTED")
	}
	if value.Invited && r.URL.Path != "/auth/v1/user" && r.URL.Path != "/rest/v1/rpc/session_context" && r.URL.Path != "/auth/v1/logout" {
		return "", fail(403, "ACTIVATION_REQUIRED")
	}
	uid := value.ID

	return uid, nil
}
func (s *Server) permission(ctx context.Context, uid, code string) bool {
	b, e := s.query(ctx, uid, "authenticated", "SELECT to_jsonb(organizer_private.has_permission($1))", code)
	return e == nil && string(b) == "true"
}
func (s *Server) admin(ctx context.Context, uid string) bool {
	b, e := s.query(ctx, uid, "authenticated", "SELECT to_jsonb(organizer_private.is_admin())")
	return e == nil && string(b) == "true"
}
func (s *Server) ServeHTTP(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("X-Content-Type-Options", "nosniff")
	w.Header().Set("Cache-Control", "private, no-store")
	w.Header().Set("Vary", "Origin")
	origin := r.Header.Get("Origin")
	if origin != "" {
		if !s.Allowed[origin] {
			report(w, fail(403, "ORIGIN_DENIED"))
			return
		}
		w.Header().Set("Access-Control-Allow-Origin", origin)
		w.Header().Set("Access-Control-Allow-Methods", "GET, HEAD, POST, PATCH, PUT, DELETE, OPTIONS")
		w.Header().Set("Access-Control-Allow-Headers", "Authorization, Content-Type, apikey, Accept-Profile, Content-Profile, Prefer, Range")
		w.Header().Set("Access-Control-Expose-Headers", "Content-Range, Content-Length, Accept-Ranges")
	}
	if r.Method == "OPTIONS" {
		w.WriteHeader(204)
		return
	}
	defer func() {
		if recover() != nil {
			slog.Error("request panicked")
			report(w, fail(500, "INTERNAL_ERROR"))
		}
	}()
	var e error
	switch {
	case r.URL.Path == "/healthz" && r.Method == "GET":
		ctx, cancel := context.WithTimeout(r.Context(), 2*time.Second)
		defer cancel()
		if e = s.DB.Ping(ctx); e == nil {
			write(w, 200, map[string]string{"status": "ok", "provider": "go"})
		}
	case strings.HasPrefix(r.URL.Path, "/rest/v1/rpc/"):
		e = s.rpc(w, r)
	case strings.HasPrefix(r.URL.Path, "/rest/v1/"):
		e = s.rest(w, r)
	case r.URL.Path == "/functions/v1/organizer-api" && r.Method == "POST":
		e = s.actions(w, r)
	case strings.HasPrefix(r.URL.Path, "/auth/v1/"):
		e = s.auth(w, r)
	case strings.HasPrefix(r.URL.Path, "/storage/v1/"):
		e = s.storage(w, r)
	default:
		e = fail(404, "NOT_FOUND")
	}
	if e != nil {
		report(w, e)
	}
}
func Run() error {
	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()
	for _, tool := range []string{"ffmpeg", "ffprobe"} {
		if _, e := exec.LookPath(tool); e != nil {
			return fmt.Errorf("%s is required; use the provided Docker image", tool)
		}
	}

	if os.Getenv("DATABASE_URL") == "" {
		return errors.New("DATABASE_URL is required")
	}
	config, e := pgxpool.ParseConfig(os.Getenv("DATABASE_URL"))
	if e != nil {
		return e
	}
	maxConnections, e := boundedEnv("DB_MAX_CONNS", 10, 1, 32)
	if e != nil {
		return e
	}
	loginConcurrency, e := boundedEnv("LOGIN_CONCURRENCY", 2, 1, 4)
	if e != nil {
		return e
	}
	config.MaxConns = int32(maxConnections)
	config.MaxConnLifetime = time.Hour
	db, e := pgxpool.NewWithConfig(ctx, config)
	if e != nil {
		return e
	}
	defer db.Close()
	if e = db.Ping(ctx); e != nil {
		return e
	}
	var databaseRole string
	if e = db.QueryRow(ctx, "SELECT current_user").Scan(&databaseRole); e != nil {
		return e
	}
	if databaseRole != "livina_api" {
		return errors.New("runtime must use livina_api role; use migrate command for setup")
	}

	u, e := url.Parse(os.Getenv("PUBLIC_URL"))
	if e != nil || u.Host == "" || u.Path != "" || u.RawQuery != "" || u.User != nil || (u.Scheme != "https" && !(u.Scheme == "http" && (u.Hostname() == "localhost" || u.Hostname() == "127.0.0.1"))) {
		return errors.New("PUBLIC_URL must be an HTTPS origin (HTTP only for localhost)")
	}
	s := &Server{DB: db, Origin: u.String(), Media: os.Getenv("MEDIA_DIR"), Allowed: map[string]bool{}, LoginSlots: make(chan struct{}, loginConcurrency), MediaSlots: make(chan struct{}, 1)}
	if s.Media == "" {
		s.Media = "./data/media"
	}
	if e = os.MkdirAll(s.Media, 0700); e != nil {
		return e
	}
	if e = json.Unmarshal(manifest, &s.Modules); e != nil {
		return e
	}
	for _, o := range strings.Split(os.Getenv("ALLOWED_ORIGINS"), ",") {
		if o = strings.TrimSpace(o); o != "" {
			s.Allowed[o] = true
		}
	}
	if len(s.Allowed) == 0 {
		return errors.New("ALLOWED_ORIGINS is required")
	}
	addr := os.Getenv("LISTEN_ADDR")
	if addr == "" {
		addr = ":8080"
	}
	h := &http.Server{Addr: addr, Handler: s, ReadHeaderTimeout: 10 * time.Second, ReadTimeout: 10 * time.Minute, WriteTimeout: 10 * time.Minute, IdleTimeout: 60 * time.Second, MaxHeaderBytes: 16384}
	shutdownDone := make(chan struct{})
	go func() {
		<-ctx.Done()
		c, cancel := context.WithTimeout(context.Background(), 20*time.Second)
		defer cancel()
		_ = h.Shutdown(c)
		close(shutdownDone)
	}()
	e = h.ListenAndServe()
	if errors.Is(e, http.ErrServerClosed) {
		<-shutdownDone
		return nil
	}
	return e
}
func quoted(v string) string { return pgx.Identifier{v}.Sanitize() }
func sortedKeys(v map[string]any) []string {
	keys := make([]string, 0, len(v))
	for k := range v {
		keys = append(keys, k)
	}
	sort.Strings(keys)
	return keys
}

// Trust the client-IP header only from explicitly configured reverse-proxy networks.
func clientIP(r *http.Request) string {
	host, _, _ := net.SplitHostPort(r.RemoteAddr)
	peer, e := netip.ParseAddr(host)
	if e != nil {
		return "unknown"
	}
	for _, cidr := range strings.Split(os.Getenv("TRUSTED_PROXY_CIDRS"), ",") {
		prefix, e := netip.ParsePrefix(strings.TrimSpace(cidr))
		if e == nil && prefix.Contains(peer) {
			client, e := netip.ParseAddr(r.Header.Get("X-Livina-Client-IP"))
			if e == nil {
				return client.String()
			}
		}
	}
	return peer.String()
}

func boundedEnv(key string, fallback, minimum, maximum int) (int, error) {
	value := os.Getenv(key)
	if value == "" {
		return fallback, nil
	}
	n, e := strconv.Atoi(value)
	if e != nil || n < minimum || n > maximum {
		return 0, fmt.Errorf("%s must be between %d and %d", key, minimum, maximum)
	}
	return n, nil
}
