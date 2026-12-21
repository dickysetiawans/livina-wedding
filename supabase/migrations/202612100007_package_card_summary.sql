BEGIN;
ALTER TABLE organizer.packages ADD COLUMN summary_benefits jsonb NOT NULL DEFAULT '[]'::jsonb
 CHECK(jsonb_typeof(summary_benefits)='array' AND jsonb_array_length(summary_benefits)<=8 AND (summary_benefits='[]'::jsonb OR organizer_private.valid_package_benefits(summary_benefits))),
 ADD COLUMN service_scope text NOT NULL DEFAULT 'full' CHECK(service_scope IN ('full','wo_only'));
UPDATE organizer.packages SET service_scope='wo_only' WHERE package_kind='non_venue' AND lower(btrim(name)) IN ('wo full day','wo crew full day');
UPDATE organizer.packages SET summary_benefits='["Venue & catering mengikuti hotel/resto yang dipilih","Makeup & busana pengantin","Dekorasi pelaminan maksimal 6 meter","Dokumentasi foto & video","Entertainment, WO, MC, dan bonus"]'::jsonb
 WHERE name IN ('Hotel & Resto 100 pax','Hotel & Resto 200 pax','Hotel & Resto 300 pax') AND catering_source='venue';
ALTER FUNCTION organizer.public_packages() RENAME TO public_packages_before_card_summary;
REVOKE ALL ON FUNCTION organizer.public_packages_before_card_summary() FROM PUBLIC,anon,authenticated,service_role;
CREATE FUNCTION organizer.public_packages() RETURNS jsonb LANGUAGE sql STABLE SECURITY DEFINER SET search_path='' AS $$
 WITH base AS (SELECT organizer.public_packages_before_card_summary() AS data)
 SELECT jsonb_set(data,'{packages}',coalesce((SELECT jsonb_agg(p || jsonb_build_object('summary_benefits',pk.summary_benefits,'service_scope',pk.service_scope) ORDER BY ord)
 FROM jsonb_array_elements(data->'packages') WITH ORDINALITY AS entries(p,ord) JOIN organizer.packages pk ON pk.id=(p->>'id')::uuid),'[]'::jsonb)) FROM base;
$$;
REVOKE ALL ON FUNCTION organizer.public_packages() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION organizer.public_packages() TO anon,authenticated,service_role;
NOTIFY pgrst,'reload schema';
COMMIT;
