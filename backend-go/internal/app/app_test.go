package app

import (
	"bytes"
	"context"
	"encoding/binary"
	"encoding/json"
	"github.com/jackc/pgx/v5/pgxpool"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"
)

func TestPasswords(t *testing.T) {
	if passwordOK("123456789012") || passwordOK("abcdefghijkl") || !passwordOK("SafeExample12345") {
		t.Fatal("password policy")
	}
	salt, hash, e := passwordHash("SafeExample12345")
	if e != nil || !passwordMatches("SafeExample12345", salt, hash) || passwordMatches("WrongPassword123", salt, hash) {
		t.Fatal("password verification")
	}
	salt2, _, _ := passwordHash("SafeExample12345")
	if bytes.Equal(salt, salt2) {
		t.Fatal("salts must differ")
	}
}
func TestOriginsAndPaths(t *testing.T) {
	s := &Server{Allowed: map[string]bool{"https://frontend.test": true}, Media: t.TempDir()}
	r := httptest.NewRequest("POST", "https://api.test/functions/v1/organizer-api", strings.NewReader(`{}`))
	r.Header.Set("Origin", "https://foreign.test")
	w := httptest.NewRecorder()
	s.ServeHTTP(w, r)
	if w.Code != 403 {
		t.Fatal(w.Code)
	}
	if _, e := s.mediaPath("../escape"); e == nil {
		t.Fatal("path escape")
	}
	if _, e := s.mediaPath("user/media/photo.webp"); e != nil {
		t.Fatal(e)
	}
}
func mp4Box(kind string, body []byte) []byte {
	b := make([]byte, len(body)+8)
	binary.BigEndian.PutUint32(b, uint32(len(b)))
	copy(b[4:], kind)
	copy(b[8:], body)
	return b
}
func TestMP4References(t *testing.T) {
	file := func(external bool) []byte {
		flags := []byte{0, 0, 0, 1}
		if external {
			flags[3] = 0
		}
		ref := mp4Box("url ", flags)
		dref := mp4Box("dref", append(make([]byte, 8), ref...))
		moov := mp4Box("moov", mp4Box("trak", mp4Box("mdia", mp4Box("minf", mp4Box("dinf", dref)))))
		return bytes.Join([][]byte{mp4Box("ftyp", []byte("isom0000")), moov, mp4Box("mdat", []byte{1})}, nil)
	}
	for _, external := range []bool{false, true} {
		b := file(external)
		e := localMP4(bytes.NewReader(b), int64(len(b)))
		if (e != nil) != external {
			t.Fatalf("external=%v error=%v", external, e)
		}
	}
	b := append(file(false), mp4Box("moof", nil)...)
	if localMP4(bytes.NewReader(b), int64(len(b))) == nil {
		t.Fatal("fragmented accepted")
	}
}
func TestIntegration(t *testing.T) {
	url := os.Getenv("TEST_DATABASE_URL")
	if url == "" {
		t.Skip("set TEST_DATABASE_URL to a disposable empty PostgreSQL database")
	}
	root, e := filepath.Abs("../..")
	if e != nil {
		t.Fatal(e)
	}
	previous, _ := os.Getwd()
	if e = os.Chdir(root); e != nil {
		t.Fatal(e)
	}
	defer os.Chdir(previous)
	t.Setenv("DATABASE_ADMIN_URL", url)
	t.Setenv("API_DB_PASSWORD", "qa-only-runtime-password-123456")
	t.Setenv("ADMIN_EMAIL", "qa@example.test")
	t.Setenv("ADMIN_NAME", "QA Admin")
	t.Setenv("ADMIN_PASSWORD", "QAinitialPassword12345")
	if e = Migrate(); e != nil {
		t.Fatal(e)
	}
	if e = BootstrapAdmin(); e != nil {
		t.Fatal(e)
	}
	runtimeURL := strings.Replace(url, "postgres@", "livina_api:qa-only-runtime-password-123456@", 1)
	db, e := pgxpool.New(context.Background(), runtimeURL)
	if e != nil {
		t.Fatal(e)
	}
	defer db.Close()
	s := &Server{DB: db, Origin: "https://api.test", Allowed: map[string]bool{"https://frontend.test": true}, Media: t.TempDir(), LoginSlots: make(chan struct{}, 2)}
	if e = json.Unmarshal(manifest, &s.Modules); e != nil {
		t.Fatal(e)
	}
	call := func(method, path, bearer string, body any, want int) json.RawMessage {
		t.Helper()
		b, _ := json.Marshal(body)
		r := httptest.NewRequest(method, "https://api.test"+path, bytes.NewReader(b))
		r.Header.Set("Origin", "https://frontend.test")
		r.Header.Set("Authorization", "Bearer "+bearer)
		w := httptest.NewRecorder()
		s.ServeHTTP(w, r)
		if w.Code != want {
			t.Fatalf("%s %s got %d want %d: %s", method, path, w.Code, want, w.Body.String())
		}
		return w.Body.Bytes()
	}
	login := call("POST", "/functions/v1/organizer-api", "", map[string]any{"action": "login", "email": "qa@example.test", "password": "QAinitialPassword12345"}, 200)
	var auth struct {
		Session struct {
			Access  string `json:"access_token"`
			Refresh string `json:"refresh_token"`
		} `json:"session"`
	}
	if e = json.Unmarshal(login, &auth); e != nil || auth.Session.Access == "" {
		t.Fatal("login response", e)
	}
	access := auth.Session.Access
	create := func(table string, input map[string]any) string {
		t.Helper()
		b := call("POST", "/rest/v1/"+table, access, input, 201)
		var rows []map[string]any
		if e = json.Unmarshal(b, &rows); e != nil || len(rows) != 1 {
			t.Fatal(string(b))
		}
		return rows[0]["id"].(string)
	}
	category := create("package_categories", map[string]any{"name": "Nasional QA"})
	pkg := create("packages", map[string]any{"name": "Bronze QA", "category_id": category, "package_kind": "non_venue", "catering_source": "package", "price": 59500000, "benefits": []string{"Full benefit"}, "summary_benefits": []string{"Specific highlight"}, "status": "published"})
	create("package_sections", map[string]any{"package_id": pkg, "name": "Makeup & Busana", "benefits": []string{"Makeup akad CPW", "Busana akad"}, "status": "published"})
	create("package_variants", map[string]any{"package_id": pkg, "name": "300 pax", "pax": 300, "price": 59500000, "status": "published"})
	public := call("POST", "/rest/v1/rpc/public_content", "", map[string]any{}, 200)
	if !bytes.Contains(public, []byte("Specific highlight")) || !bytes.Contains(public, []byte("Busana akad")) || !bytes.Contains(public, []byte("300 pax")) {
		t.Fatal("public projection incomplete", string(public))
	}
	call("POST", "/rest/v1/rpc/list_data", access, map[string]any{"p_module": "packages", "p_page": 1, "p_per_page": 10, "p_search": "Bronze", "p_filters": map[string]any{}}, 200)
	create("services", map[string]any{"title": "Wedding QA", "slug": "wedding-qa", "summary": "QA", "description": "Complete details"})
	call("GET", "/rest/v1/services?select=id,name:title,sort_order&order=sort_order.asc,id.asc&limit=1000&offset=0", access, nil, 200)
	position := create("positions", map[string]any{"name": "Leader QA"})
	create("team_members", map[string]any{"name": "Crew QA", "position_id": position, "biography": "Biography", "is_founder": false, "status": "draft"})
	call("GET", "/rest/v1/templates?select=code,name,description&order=code", access, nil, 200)
	call("POST", "/rest/v1/rpc/set_template", access, map[string]any{"p_code": "style-2"}, 200)
	call("PATCH", "/rest/v1/packages?id=eq."+pkg, access, map[string]any{"summary_benefits": []string{"Updated summary"}}, 200)
	call("PATCH", "/rest/v1/packages?id=eq."+pkg, access, map[string]any{"created_by": "forged"}, 422)
	call("DELETE", "/rest/v1/packages", access, nil, 422)
	call("GET", "/rest/v1/credentials", access, nil, 404)
	call("POST", "/rest/v1/rpc/take_login_attempt", access, map[string]any{}, 404)
	// Every admin module uses the same list_data contract, including new gallery/vendor modules.
	for table := range s.Modules {
		if table == "site_settings" {
			continue
		}
		call("POST", "/rest/v1/rpc/list_data", access, map[string]any{"p_module": table, "p_page": 1, "p_per_page": 10, "p_search": "", "p_filters": map[string]any{}}, 200)
	}
	var editorRole, readPermission string
	ownerConn, e := adminDB(context.Background())
	if e != nil {
		t.Fatal(e)
	}
	if e = ownerConn.QueryRow(context.Background(), "SELECT id::text FROM organizer.roles WHERE code='editor'").Scan(&editorRole); e != nil {
		t.Fatal(e)
	}
	if e = ownerConn.QueryRow(context.Background(), "SELECT id::text FROM organizer.permissions WHERE code='packages.read'").Scan(&readPermission); e != nil {
		t.Fatal(e)
	}
	ownerConn.Close(context.Background())
	call("POST", "/rest/v1/rpc/set_role_permissions", access, map[string]any{"p_role_id": editorRole, "p_permission_ids": []string{readPermission}}, 200)
	// Refresh consumes the previous pair and logout immediately revokes the replacement.
	fresh := call("POST", "/auth/v1/token?grant_type=refresh_token", "", map[string]any{"refresh_token": auth.Session.Refresh}, 200)
	var next struct {
		Access string `json:"access_token"`
	}
	json.Unmarshal(fresh, &next)
	call("GET", "/auth/v1/user", access, nil, 401)
	call("POST", "/auth/v1/token?grant_type=refresh_token", "", map[string]any{"refresh_token": auth.Session.Refresh}, 401)
	call("POST", "/auth/v1/logout?scope=local", next.Access, map[string]any{}, 200)
	call("GET", "/auth/v1/user", next.Access, nil, 401)
	// Signed upload tokens are one-use; draft files cannot be requested by public path.
	session, e := s.newSession(context.Background(), func() string {
		var u string
		if e = db.QueryRow(context.Background(), "SELECT user_id::text FROM go_backend.credentials LIMIT 1").Scan(&u); e != nil {
			t.Fatal(e)
		}
		return u
	}())
	if e != nil {
		t.Fatal(e)
	}
	access = session["access_token"].(string)
	uploaded := call("POST", "/functions/v1/organizer-api", access, map[string]any{"action": "upload-photo", "name": "qa.webp", "kind": "image", "mime": "image/webp", "size": 4, "alt_text": "QA image"}, 200)
	var signed struct {
		URL string `json:"url"`
		ID  string `json:"id"`
	}
	json.Unmarshal(uploaded, &signed)
	r := httptest.NewRequest("PUT", "https://api.test/storage/v1"+signed.URL, strings.NewReader("test"))
	r.Header.Set("Origin", "https://frontend.test")
	w := httptest.NewRecorder()
	s.ServeHTTP(w, r)
	if w.Code != 200 {
		t.Fatal(w.Code, w.Body.String())
	}
	r = httptest.NewRequest("PUT", "https://api.test/storage/v1"+signed.URL, strings.NewReader("test"))
	w = httptest.NewRecorder()
	s.ServeHTTP(w, r)
	if w.Code != 401 {
		t.Fatal("upload token replay", w.Code)
	}
	call("POST", "/storage/v1/object/sign/organizer-media/unknown.webp", "", map[string]any{}, 404)
	// A permissionless editor cannot mutate packages even through the native endpoint.
	adminDB, e := adminDB(context.Background())
	if e != nil {
		t.Fatal(e)
	}
	defer adminDB.Close(context.Background())
	editor := newID()
	_, e = adminDB.Exec(context.Background(), "INSERT INTO auth.users VALUES($1,'editor@example.test')", editor)
	if e == nil {
		_, e = adminDB.Exec(context.Background(), "INSERT INTO organizer.users(id,role_id,name,email) SELECT $1,id,'Editor','editor@example.test' FROM organizer.roles WHERE code='editor'", editor)
	}
	if e != nil {
		t.Fatal(e)
	}
	es, e := s.newSession(context.Background(), editor)
	if e != nil {
		t.Fatal(e)
	}
	call("POST", "/rest/v1/packages", es["access_token"].(string), map[string]any{"name": "Forbidden", "category_id": category, "package_kind": "non_venue", "price": 1, "benefits": []string{"x"}}, 403)
	// Missing SMTP must fail explicitly, and invitation tokens can only activate an account.
	t.Setenv("SMTP_ADDR", "")
	call("POST", "/functions/v1/organizer-api", access, map[string]any{"action": "create-user", "name": "Invite QA", "email": "invite@example.test", "role_id": editorRole}, 503)
	invitedID := newID()
	_, e = adminDB.Exec(context.Background(), "INSERT INTO auth.users VALUES($1,'invite@example.test')", invitedID)
	if e != nil {
		t.Fatal(e)
	}
	call("POST", "/functions/v1/organizer-api", access, map[string]any{"action": "create-user", "name": "Invite QA", "email": "invite@example.test", "role_id": editorRole, "auth_user_id": invitedID, "is_active": true}, 201)
	inviteAccess, inviteRefresh := token(), token()
	_, e = db.Exec(context.Background(), "INSERT INTO go_backend.sessions(access_hash,refresh_hash,user_id,expires_at,refresh_expires_at,invited) VALUES($1,$2,$3,now()+interval '1 hour',now()+interval '1 hour',true)", digest(inviteAccess), digest(inviteRefresh), invitedID)
	if e != nil {
		t.Fatal(e)
	}
	call("GET", "/auth/v1/user", inviteAccess, nil, 200)
	call("GET", "/rest/v1/packages", inviteAccess, nil, 403)
	call("PUT", "/auth/v1/user", inviteAccess, map[string]any{"password": "InviteActivated12345"}, 200)
	call("GET", "/rest/v1/packages", inviteAccess, nil, 200)
	call("PUT", "/auth/v1/user", inviteAccess, map[string]any{"password": "ReplayedPassword12345"}, 403)
	// Changing password needs the old password and revokes the current session.
	call("POST", "/functions/v1/organizer-api", access, map[string]any{"action": "change-password", "current_password": "QAinitialPassword12345", "password": "UpdatedQAPassword12345"}, 200)
	call("GET", "/auth/v1/user", access, nil, 401)

}

func TestResourceConfiguration(t *testing.T) {
	t.Setenv("LOGIN_CONCURRENCY", "1")
	n, e := boundedEnv("LOGIN_CONCURRENCY", 2, 1, 4)
	if e != nil || n != 1 {
		t.Fatal(n, e)
	}
	for _, bad := range []string{"0", "-1", "99999999", "abc"} {
		t.Setenv("LOGIN_CONCURRENCY", bad)
		if _, e := boundedEnv("LOGIN_CONCURRENCY", 2, 1, 4); e == nil {
			t.Fatal("invalid concurrency accepted", bad)
		}
	}
	t.Setenv("DB_MAX_CONNS", "4")
	if n, e := boundedEnv("DB_MAX_CONNS", 10, 1, 32); e != nil || n != 4 {
		t.Fatal(n, e)
	}
}
