-- Read-only diagnostics. Run after migrations 006-009 in the Livina project.
SELECT table_name,column_name FROM information_schema.columns
WHERE table_schema='organizer' AND (
 (table_name='site_settings' AND column_name IN ('show_vendor_section','instagram_username','seo_site_name','seo_title','seo_description','favicon_media_id')) OR
 (table_name='packages' AND column_name IN ('summary_benefits','service_scope')) OR table_name='gallery_items') ORDER BY table_name,ordinal_position;
SELECT routine_name FROM information_schema.routines WHERE routine_schema='organizer' AND routine_name IN ('public_gallery','public_packages','public_vendors','list_data');
SELECT id,public,file_size_limit FROM storage.buckets WHERE id IN ('organizer-staging','organizer-media');
SELECT code FROM organizer.permissions WHERE module='gallery_items' ORDER BY code;
SELECT status,kind,count(*) FROM organizer.gallery_items GROUP BY status,kind;
SELECT jsonb_array_length(organizer.public_gallery()) AS published_gallery_items;
