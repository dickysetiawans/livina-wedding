-- Only for a NEW standalone PostgreSQL database, never run on Supabase.
DO $$ BEGIN
 IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='anon') THEN CREATE ROLE anon NOLOGIN; END IF;
 IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='authenticated') THEN CREATE ROLE authenticated NOLOGIN; END IF;
 IF NOT EXISTS(SELECT 1 FROM pg_roles WHERE rolname='service_role') THEN CREATE ROLE service_role NOLOGIN BYPASSRLS; END IF;
END $$;
CREATE SCHEMA auth;
CREATE TABLE auth.users(id uuid PRIMARY KEY, email text UNIQUE NOT NULL);
CREATE FUNCTION auth.uid() RETURNS uuid LANGUAGE sql STABLE AS $$ SELECT nullif(current_setting('request.jwt.claim.sub',true),'')::uuid $$;
GRANT USAGE ON SCHEMA auth TO anon,authenticated,service_role;
GRANT EXECUTE ON FUNCTION auth.uid() TO anon,authenticated,service_role;
CREATE SCHEMA storage;
CREATE TABLE storage.buckets(id text PRIMARY KEY,name text,public boolean,file_size_limit bigint,allowed_mime_types text[]);
CREATE TABLE storage.objects(id uuid PRIMARY KEY DEFAULT gen_random_uuid(),bucket_id text,name text);
ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;
CREATE SCHEMA go_backend;
CREATE TABLE go_backend.credentials(user_id uuid PRIMARY KEY REFERENCES auth.users(id),salt bytea NOT NULL,password_hash bytea NOT NULL);
CREATE TABLE go_backend.sessions(access_hash text PRIMARY KEY,refresh_hash text UNIQUE NOT NULL,user_id uuid NOT NULL REFERENCES auth.users(id),expires_at timestamptz NOT NULL,refresh_expires_at timestamptz NOT NULL,invited boolean NOT NULL DEFAULT false);
CREATE INDEX ON go_backend.sessions(user_id);
CREATE TABLE go_backend.tickets(token_hash text PRIMARY KEY,media_id uuid NOT NULL,operation text NOT NULL CHECK(operation IN ('upload','read')),expires_at timestamptz NOT NULL,used boolean NOT NULL DEFAULT false);
REVOKE ALL ON SCHEMA go_backend FROM PUBLIC,anon,authenticated;
