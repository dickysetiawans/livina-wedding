GRANT USAGE ON SCHEMA organizer,organizer_private,auth,go_backend TO livina_api;
GRANT authenticated,anon,service_role TO livina_api;
GRANT SELECT,INSERT,UPDATE,DELETE ON ALL TABLES IN SCHEMA go_backend TO livina_api;
GRANT SELECT,INSERT,UPDATE ON auth.users TO livina_api;
GRANT SELECT,INSERT,UPDATE ON auth.users TO service_role;
GRANT USAGE ON SCHEMA auth,go_backend TO service_role;
GRANT SELECT,INSERT,UPDATE,DELETE ON ALL TABLES IN SCHEMA go_backend TO service_role;
