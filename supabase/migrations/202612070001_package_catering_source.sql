-- Apply after 202611230001_complete_package_catalog.sql.
BEGIN;
ALTER TABLE organizer.packages ADD COLUMN catering_source text NOT NULL DEFAULT 'unspecified'
 CHECK(catering_source IN ('unspecified','venue','package'));
CREATE OR REPLACE FUNCTION organizer.public_packages() RETURNS jsonb LANGUAGE sql STABLE SECURITY DEFINER SET search_path='' AS $$
 WITH base AS (SELECT organizer_private.package_catalog_base() AS data)
 SELECT jsonb_set(data,'{packages}',coalesce((SELECT jsonb_agg(p || jsonb_build_object(
 'price',coalesce((SELECT min(v.price) FROM organizer.package_variants v WHERE v.package_id=(p->>'id')::uuid AND v.status='published'),(p->>'price')::bigint),
 'catering_source',(SELECT pk.catering_source FROM organizer.packages pk WHERE pk.id=(p->>'id')::uuid),
 'sections',(SELECT coalesce(jsonb_agg(jsonb_build_object('id',s.id,'name',s.name,'benefits',s.benefits) ORDER BY s.sort_order,s.id),'[]') FROM organizer.package_sections s WHERE s.package_id=(p->>'id')::uuid AND s.status='published'),
 'variants',(SELECT coalesce(jsonb_agg(jsonb_build_object('id',v.id,'name',v.name,'pax',v.pax,'price',v.price,'notes',v.notes,'venue_name',vn.name,'region',vn.region) ORDER BY v.sort_order,v.id),'[]') FROM organizer.package_variants v LEFT JOIN organizer.venues vn ON vn.id=v.venue_id WHERE v.package_id=(p->>'id')::uuid AND v.status='published'),
 'vendors',(SELECT coalesce(jsonb_agg(jsonb_build_object('id',a.id,'name',v.name,'category',v.vendor_category,'instagram',v.instagram,'description',v.description,'photo_media_id',(SELECT m.id FROM organizer.media_files m WHERE m.id=v.photo_media_id AND m.kind='image' AND m.status='ready'),'is_included',a.is_included,'price',a.price,'notes',a.notes) ORDER BY a.sort_order,a.id),'[]') FROM organizer.package_vendors a JOIN organizer.vendors v ON v.id=a.vendor_id WHERE a.package_id=(p->>'id')::uuid AND a.status='published')
 )) FROM jsonb_array_elements(data->'packages') p),'[]')) FROM base;
$$;
REVOKE ALL ON FUNCTION organizer.public_packages() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION organizer.public_packages() TO anon,authenticated,service_role;

NOTIFY pgrst,'reload schema';
COMMIT;
