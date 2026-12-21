-- Safe to rerun. Repairs the setting omitted when only migrations 004/005 were applied.
BEGIN;
ALTER TABLE organizer.site_settings ADD COLUMN IF NOT EXISTS show_vendor_section boolean DEFAULT false;
UPDATE organizer.site_settings SET show_vendor_section=false WHERE show_vendor_section IS NULL;
ALTER TABLE organizer.site_settings ALTER COLUMN show_vendor_section SET DEFAULT false,
 ALTER COLUMN show_vendor_section SET NOT NULL;
CREATE OR REPLACE FUNCTION organizer.public_vendors() RETURNS jsonb LANGUAGE sql STABLE SECURITY DEFINER SET search_path='' AS $$
 SELECT coalesce(jsonb_agg(jsonb_build_object('id',v.id,'name',v.name,'category',v.vendor_category,
 'instagram',v.instagram,'description',v.description,'is_default',v.is_default,'upgrade_price',v.upgrade_price,
 'photo_media_id',(SELECT m.id FROM organizer.media_files m WHERE m.id=v.photo_media_id AND m.status='ready' AND m.kind='image'),
 'photos',(SELECT coalesce(jsonb_agg(jsonb_build_object('id',f.id,'name',f.name,'photo_media_id',f.photo_media_id,'caption',f.caption) ORDER BY f.sort_order,f.id),'[]'::jsonb)
 FROM organizer.vendor_photos f JOIN organizer.media_files m ON m.id=f.photo_media_id AND m.kind='image' AND m.status='ready' WHERE f.vendor_id=v.id AND f.status='published'),
 'offers',(SELECT coalesce(jsonb_agg(jsonb_build_object('package_name',p.name,'is_included',a.is_included,'price',a.price,'notes',a.notes) ORDER BY p.sort_order,p.id),'[]'::jsonb)
 FROM organizer.package_vendors a JOIN organizer.packages p ON p.id=a.package_id JOIN organizer.package_categories c ON c.id=p.category_id
 LEFT JOIN organizer.package_subcategories sc ON sc.id=p.subcategory_id
 WHERE a.vendor_id=v.id AND a.status='published' AND p.status='published' AND c.is_active AND (p.subcategory_id IS NULL OR sc.is_active))) ORDER BY v.sort_order,v.id),'[]'::jsonb)
 FROM organizer.vendors v WHERE v.is_active AND EXISTS(SELECT 1 FROM organizer.site_settings s WHERE s.status='published' AND s.show_vendor_section);
$$;
NOTIFY pgrst,'reload schema';
COMMIT;
SELECT column_name FROM information_schema.columns WHERE table_schema='organizer' AND table_name='site_settings'
 AND column_name IN ('show_vendor_section','instagram_username','seo_site_name','seo_title','seo_description','favicon_media_id') ORDER BY column_name;
