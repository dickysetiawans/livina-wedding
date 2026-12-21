package app

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"fmt"
	"github.com/jackc/pgx/v5"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"time"
)

func adminDB(ctx context.Context) (*pgx.Conn, error) {
	url := os.Getenv("DATABASE_ADMIN_URL")
	if url == "" {
		return nil, fmt.Errorf("DATABASE_ADMIN_URL required only for setup commands")
	}
	return pgx.Connect(ctx, url)
}
func Migrate() error {
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Minute)
	defer cancel()
	db, e := adminDB(ctx)
	if e != nil {
		return e
	}
	defer db.Close(ctx)
	if _, e = db.Exec(ctx, "SELECT pg_advisory_lock(202612,101)"); e != nil {
		return e
	}
	defer db.Exec(ctx, "SELECT pg_advisory_unlock(202612,101)")
	var exists bool
	if e = db.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM information_schema.schemata WHERE schema_name='go_backend')").Scan(&exists); e != nil {
		return e
	}
	if !exists {
		var organizerExists bool
		if e = db.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM information_schema.schemata WHERE schema_name='organizer')").Scan(&organizerExists); e != nil {
			return e
		}
		if organizerExists {
			return fmt.Errorf("refusing bootstrap over existing organizer database; use a new standalone database")
		}
		b, e := os.ReadFile("migrations/000_bootstrap.sql")
		if e != nil {
			return e
		}
		if _, e = db.Exec(ctx, string(b)); e != nil {
			return e
		}
	}
	if _, e = db.Exec(ctx, `CREATE TABLE IF NOT EXISTS go_backend.migrations(name text PRIMARY KEY,checksum text NOT NULL,applied_at timestamptz NOT NULL DEFAULT now())`); e != nil {
		return e
	}
	directory := os.Getenv("ORGANIZER_MIGRATIONS_DIR")
	if directory == "" {
		directory = "../supabase/migrations"
	}
	files, e := filepath.Glob(filepath.Join(directory, "*.sql"))
	if e != nil {
		return e
	}
	if len(files) == 0 {
		return fmt.Errorf("no organizer migrations found")
	}
	sort.Strings(files)
	for _, file := range files {
		b, e := os.ReadFile(file)
		if e != nil {
			return e
		}
		hash := sha256.Sum256(b)
		sum := hex.EncodeToString(hash[:])
		name := filepath.Base(file)
		var previous string
		e = db.QueryRow(ctx, "SELECT checksum FROM go_backend.migrations WHERE name=$1", name).Scan(&previous)
		if e == nil {
			if sum != previous {
				return fmt.Errorf("migration checksum mismatch: %s", name)
			}
			continue
		}
		if e != pgx.ErrNoRows {
			return e
		}
		// Repository scripts have top-level BEGIN/COMMIT lines. Fold those into
		// this transaction so schema and migration history commit atomically.
		script := []string{}
		for _, line := range strings.Split(string(b), "\n") {
			trimmed := strings.TrimSpace(line)
			if trimmed != "BEGIN;" && trimmed != "COMMIT;" {
				script = append(script, line)
			}
		}
		tx, err := db.Begin(ctx)
		if err != nil {
			return err
		}
		if _, e = tx.Exec(ctx, strings.Join(script, "\n")); e == nil {
			_, e = tx.Exec(ctx, "INSERT INTO go_backend.migrations(name,checksum) VALUES($1,$2)", name, sum)
		}
		if e != nil {
			_ = tx.Rollback(ctx)
			return fmt.Errorf("migration %s: %w", name, e)
		}
		if e = tx.Commit(ctx); e != nil {
			return e
		}
		fmt.Println("Applied", name)
	}
	password := os.Getenv("API_DB_PASSWORD")
	if len(password) < 24 || strings.HasPrefix(password, "REPLACE_") {
		return fmt.Errorf("API_DB_PASSWORD must contain at least 24 characters")
	}
	var roleExists bool
	if e = db.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='livina_api')").Scan(&roleExists); e != nil {
		return e
	}
	verb := "CREATE ROLE"
	if roleExists {
		verb = "ALTER ROLE"
	}
	var ddl string
	if e = db.QueryRow(ctx, "SELECT format($1::text,$2::text)", verb+" livina_api LOGIN NOINHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS PASSWORD %L", password).Scan(&ddl); e != nil {
		return e
	}
	if _, e = db.Exec(ctx, ddl); e != nil {
		return e
	}
	b, e := os.ReadFile("migrations/999_runtime_role.sql")
	if e != nil {
		return e
	}
	_, e = db.Exec(ctx, string(b))
	return e
}
func BootstrapAdmin() error {
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	email, password, name := strings.ToLower(strings.TrimSpace(os.Getenv("ADMIN_EMAIL"))), os.Getenv("ADMIN_PASSWORD"), strings.TrimSpace(os.Getenv("ADMIN_NAME"))
	if email == "" || len(email) > 254 || !strings.Contains(email, "@") || !passwordOK(password) || strings.HasPrefix(password, "REPLACE_") || name == "" || len(name) > 150 {
		return fmt.Errorf("set valid ADMIN_EMAIL, ADMIN_PASSWORD (12+ letters and digits), ADMIN_NAME")
	}
	salt, hash, e := passwordHash(password)
	if e != nil {
		return e
	}
	db, e := adminDB(ctx)
	if e != nil {
		return e
	}
	defer db.Close(ctx)
	tx, e := db.Begin(ctx)
	if e != nil {
		return e
	}
	defer tx.Rollback(ctx)
	id := newID()
	_, e = tx.Exec(ctx, "INSERT INTO auth.users(id,email) VALUES($1,$2)", id, email)
	if e == nil {
		_, e = tx.Exec(ctx, "INSERT INTO organizer.users(id,role_id,name,email) SELECT $1,id,$2,$3 FROM organizer.roles WHERE code='admin'", id, name, email)
	}
	if e == nil {
		_, e = tx.Exec(ctx, "INSERT INTO go_backend.credentials VALUES($1,$2,$3)", id, salt, hash)
	}
	if e != nil {
		return e
	}
	if e = tx.Commit(ctx); e == nil {
		fmt.Println("Administrator created. Credentials were not printed.")
	}
	return e
}
