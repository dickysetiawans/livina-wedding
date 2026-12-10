-- Public vendor catalog and individually attributed portfolio images.
BEGIN;
ALTER TABLE organizer.vendors ADD COLUMN is_active boolean NOT NULL DEFAULT false,
 ADD COLUMN is_default boolean NOT NULL DEFAULT false,
 ADD COLUMN upgrade_price bigint NOT NULL DEFAULT 0 CHECK(upgrade_price BETWEEN 0 AND 999999999999);
CREATE TABLE organizer.vendor_photos (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(),vendor_id uuid NOT NULL REFERENCES organizer.vendors(id) ON DELETE CASCADE,
 name varchar(150) NOT NULL CHECK(length(btrim(name))>0),photo_media_id uuid NOT NULL REFERENCES organizer.media_files(id) ON DELETE RESTRICT,
 caption varchar(1000),status text NOT NULL DEFAULT 'draft' CHECK(status IN ('draft','published')),
 sort_order integer NOT NULL DEFAULT 0 CHECK(sort_order>=0),created_at timestamptz NOT NULL DEFAULT now(),updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX ON organizer.vendor_photos(vendor_id,sort_order,id);
ALTER TABLE organizer.vendor_photos ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON organizer.vendor_photos FROM PUBLIC,anon,authenticated;
GRANT SELECT,INSERT,UPDATE,DELETE ON organizer.vendor_photos TO authenticated;
GRANT ALL ON organizer.vendor_photos TO service_role;
INSERT INTO organizer.permissions(code,name,module)
SELECT 'vendor_photos.'||a,'Galeri vendor - '||a,'vendor_photos'
FROM unnest(ARRAY['read','create','update','delete','publish']) a ON CONFLICT(code) DO NOTHING;
CREATE POLICY module_read ON organizer.vendor_photos FOR SELECT TO authenticated USING(organizer_private.has_permission('vendor_photos.read'));
CREATE POLICY module_create ON organizer.vendor_photos FOR INSERT TO authenticated WITH CHECK(organizer_private.has_permission('vendor_photos.create'));
CREATE POLICY module_update ON organizer.vendor_photos FOR UPDATE TO authenticated USING(organizer_private.has_permission('vendor_photos.update')) WITH CHECK(organizer_private.has_permission('vendor_photos.update'));
CREATE POLICY module_delete ON organizer.vendor_photos FOR DELETE TO authenticated USING(organizer_private.has_permission('vendor_photos.delete'));
CREATE TRIGGER stamp BEFORE INSERT OR UPDATE ON organizer.vendor_photos FOR EACH ROW EXECUTE FUNCTION organizer_private.stamp();
CREATE TRIGGER publish_guard BEFORE INSERT OR UPDATE OR DELETE ON organizer.vendor_photos FOR EACH ROW EXECUTE FUNCTION organizer_private.guard_publish();
CREATE FUNCTION organizer_private.validate_vendor_portfolio_photo() RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path='' AS $$
BEGIN
 PERFORM organizer_private.require_media(NEW.photo_media_id,'image',NEW.status='published'); RETURN NEW;
END $$;
CREATE TRIGGER validate_photo BEFORE INSERT OR UPDATE ON organizer.vendor_photos FOR EACH ROW EXECUTE FUNCTION organizer_private.validate_vendor_portfolio_photo();
CREATE OR REPLACE FUNCTION organizer.list_data(p_module text,p_page integer DEFAULT 1,p_per_page integer DEFAULT 10,
 p_search text DEFAULT '',p_sort_by text DEFAULT NULL,p_sort_order text DEFAULT NULL,p_filters jsonb DEFAULT '{}')
RETURNS jsonb LANGUAGE plpgsql STABLE SECURITY INVOKER SET search_path='' AS $$
DECLARE cols text[]; search_cols text[]; filter_cols text[]; sort_col text; sort_direction text; q text; source_sql text; where_sql text:='true'; c text; n bigint; rows jsonb; pages bigint;
BEGIN
 IF p_module IS NULL OR NOT organizer_private.has_permission(CASE WHEN p_module='media_files' THEN 'media.read' ELSE p_module||'.read' END) THEN RAISE EXCEPTION 'Tidak memiliki izin membaca data' USING ERRCODE='42501'; END IF;
 CASE p_module
 WHEN 'vendor_photos' THEN cols:=ARRAY['name','sort_order','created_at'];search_cols:=ARRAY['name'];filter_cols:=ARRAY['vendor_id','status'];
 WHEN 'venues','vendors' THEN cols:=ARRAY['name','sort_order','created_at'];search_cols:=ARRAY['name'];filter_cols:=ARRAY[]::text[];
 WHEN 'package_sections','package_variants','package_vendors' THEN cols:=ARRAY['name','sort_order','created_at'];search_cols:=ARRAY['name'];filter_cols:=ARRAY['package_id','status'];
 WHEN 'package_categories' THEN cols:=ARRAY['name','sort_order','created_at'];search_cols:=ARRAY['name'];filter_cols:=ARRAY['is_active'];
 WHEN 'package_subcategories' THEN cols:=ARRAY['name','sort_order','created_at'];search_cols:=ARRAY['name','category_name'];filter_cols:=ARRAY['category_id','is_active'];
 WHEN 'packages' THEN cols:=ARRAY['name','price','sort_order','created_at'];search_cols:=ARRAY['name','category_name','subcategory_name'];filter_cols:=ARRAY['category_id','subcategory_id','package_kind','status'];
 WHEN 'package_photos' THEN cols:=ARRAY['name','sort_order','created_at'];search_cols:=ARRAY['name','package_name'];filter_cols:=ARRAY['status','package_id'];
 WHEN 'package_gallery' THEN cols:=ARRAY['name','sort_order','created_at'];search_cols:=ARRAY['name','category_name','subcategory_name'];filter_cols:=ARRAY['category_id','subcategory_id','status'];
 WHEN 'events','positions' THEN cols:=ARRAY['name','sort_order','created_at'];search_cols:=ARRAY['name'];filter_cols:=ARRAY[]::text[];
 WHEN 'users' THEN cols:=ARRAY['name','email','created_at'];search_cols:=ARRAY['name','email'];filter_cols:=ARRAY['role_id','is_active'];
 WHEN 'roles' THEN cols:=ARRAY['name','code','created_at'];search_cols:=ARRAY['name','code'];filter_cols:=ARRAY['is_active'];
 WHEN 'permissions' THEN cols:=ARRAY['name','code','module'];search_cols:=ARRAY['name','code'];filter_cols:=ARRAY['module'];
 WHEN 'role_permissions' THEN cols:=ARRAY['code','module','created_at'];search_cols:=ARRAY['code','module'];filter_cols:=ARRAY['role_id','permission_id','module'];
 WHEN 'services' THEN cols:=ARRAY['title','sort_order','created_at'];search_cols:=ARRAY['title'];filter_cols:=ARRAY['status'];
 WHEN 'team_members' THEN cols:=ARRAY['name','sort_order','created_at'];search_cols:=ARRAY['name','role_title'];filter_cols:=ARRAY['status','position_id'];
 WHEN 'testimonials' THEN cols:=ARRAY['couple_name','venue','sort_order','created_at'];search_cols:=ARRAY['couple_name','venue','event_name'];filter_cols:=ARRAY['status','publication_consent','event_id'];
 WHEN 'social_links' THEN cols:=ARRAY['label','platform','sort_order'];search_cols:=ARRAY['label'];filter_cols:=ARRAY['platform','status'];
 WHEN 'media_files' THEN cols:=ARRAY['original_name','size_bytes','created_at'];search_cols:=ARRAY['original_name'];filter_cols:=ARRAY['kind','status'];
 ELSE RAISE EXCEPTION 'Modul tidak dikenal'; END CASE;
 IF p_page IS NULL OR p_page<1 OR p_per_page IS NULL OR p_per_page NOT IN (10,25,50,100) OR p_search IS NULL OR length(p_search)>100
 OR (p_sort_order IS NOT NULL AND p_sort_order NOT IN ('asc','desc')) OR p_filters IS NULL OR jsonb_typeof(p_filters)<>'object' THEN RAISE EXCEPTION 'Parameter daftar tidak valid'; END IF;
 sort_col:=coalesce(p_sort_by,CASE WHEN 'sort_order'=ANY(cols) THEN 'sort_order' WHEN 'created_at'=ANY(cols) THEN 'created_at' ELSE cols[1] END);
 sort_direction:=coalesce(p_sort_order,CASE WHEN sort_col='created_at' THEN 'desc' ELSE 'asc' END);
 IF NOT sort_col=ANY(cols) THEN RAISE EXCEPTION 'Kolom urutan tidak diizinkan'; END IF;
 FOR c IN SELECT jsonb_object_keys(p_filters) LOOP
  IF NOT c=ANY(filter_cols) THEN RAISE EXCEPTION 'Filter tidak diizinkan: %',c; END IF;
 END LOOP;
 IF p_search<>'' AND cardinality(search_cols)>0 THEN
  where_sql:='(';
  FOREACH c IN ARRAY search_cols LOOP
   where_sql:=where_sql||format('position(lower($1) in lower(coalesce(t.%I::text,'''')))>0 OR ',c);
  END LOOP;
  where_sql:=left(where_sql,length(where_sql)-4)||')';
 END IF;
 where_sql:=where_sql||' AND to_jsonb(t) @> $2';
 source_sql:=CASE WHEN p_module='package_photos' THEN '(SELECT f.*,p.name AS package_name FROM organizer.package_photos f LEFT JOIN organizer.packages p ON p.id=f.package_id)' WHEN p_module='package_subcategories' THEN '(SELECT s.*,c.name AS category_name FROM organizer.package_subcategories s JOIN organizer.package_categories c ON c.id=s.category_id)' WHEN p_module IN ('packages','package_gallery') THEN format('(SELECT t.*,c.name AS category_name,s.name AS subcategory_name FROM organizer.%I t JOIN organizer.package_categories c ON c.id=t.category_id LEFT JOIN organizer.package_subcategories s ON s.id=t.subcategory_id)',p_module) WHEN p_module='role_permissions' THEN '(SELECT rp.*,p.code,p.module FROM organizer.role_permissions rp JOIN organizer.permissions p ON p.id=rp.permission_id)' WHEN p_module='team_members' THEN '(SELECT t.id,t.name,p.name AS role_title,t.position_id,t.biography,t.photo_media_id,t.sort_order,t.status,t.is_founder,t.created_at,t.updated_at,t.created_by,t.updated_by FROM organizer.team_members t JOIN organizer.positions p ON p.id=t.position_id)' WHEN p_module='testimonials' THEN '(SELECT t.*,e.name AS event_name FROM organizer.testimonials t LEFT JOIN organizer.events e ON e.id=t.event_id)' ELSE format('organizer.%I',p_module) END;
 q:=format('SELECT count(*) FROM %s t WHERE %s',source_sql,where_sql);
 EXECUTE q INTO n USING p_search,p_filters;
 q:=format('SELECT coalesce(jsonb_agg(to_jsonb(s)),''[]''::jsonb) FROM (SELECT t.* FROM %s t WHERE %s ORDER BY t.%I %s NULLS LAST,t.id ASC LIMIT $3 OFFSET $4) s',source_sql,where_sql,sort_col,sort_direction);
 EXECUTE q INTO rows USING p_search,p_filters,p_per_page,(p_page::bigint-1)*p_per_page;
 pages:=ceil(n::numeric/p_per_page)::bigint;
 RETURN jsonb_build_object('data',rows,'meta',jsonb_build_object('page',p_page,'per_page',p_per_page,'total_data',n,'total_pages',pages,'has_previous_page',n>0 AND p_page>1,'has_next_page',p_page<pages));
END $$;
CREATE FUNCTION organizer.public_vendors() RETURNS jsonb LANGUAGE sql STABLE SECURITY DEFINER SET search_path='' AS $$
 SELECT coalesce(jsonb_agg(jsonb_build_object('id',v.id,'name',v.name,'category',v.vendor_category,
 'instagram',v.instagram,'description',v.description,'is_default',v.is_default,'upgrade_price',v.upgrade_price,
 'photo_media_id',(SELECT m.id FROM organizer.media_files m WHERE m.id=v.photo_media_id AND m.status='ready' AND m.kind='image'),
 'photos',(SELECT coalesce(jsonb_agg(jsonb_build_object('id',f.id,'name',f.name,'photo_media_id',f.photo_media_id,'caption',f.caption) ORDER BY f.sort_order,f.id),'[]'::jsonb)
 FROM organizer.vendor_photos f JOIN organizer.media_files m ON m.id=f.photo_media_id AND m.kind='image' AND m.status='ready' WHERE f.vendor_id=v.id AND f.status='published'),
 'offers',(SELECT coalesce(jsonb_agg(jsonb_build_object('package_name',p.name,'is_included',a.is_included,'price',a.price,'notes',a.notes) ORDER BY p.sort_order,p.id),'[]'::jsonb)
 FROM organizer.package_vendors a JOIN organizer.packages p ON p.id=a.package_id JOIN organizer.package_categories c ON c.id=p.category_id
 LEFT JOIN organizer.package_subcategories sc ON sc.id=p.subcategory_id
 WHERE a.vendor_id=v.id AND a.status='published' AND p.status='published' AND c.is_active AND (p.subcategory_id IS NULL OR sc.is_active))) ORDER BY v.sort_order,v.id),'[]'::jsonb)
 FROM organizer.vendors v WHERE v.is_active;
$$;
REVOKE ALL ON FUNCTION organizer.public_vendors() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION organizer.public_vendors() TO anon,authenticated,service_role;
ALTER FUNCTION organizer_private.media_published(uuid) RENAME TO media_published_before_vendor_portfolio;
CREATE FUNCTION organizer_private.media_published(p_id uuid) RETURNS boolean LANGUAGE sql STABLE SECURITY DEFINER SET search_path='' AS $$
 SELECT organizer_private.media_published_before_vendor_portfolio(p_id) OR EXISTS
 (SELECT 1 FROM organizer.vendors v WHERE v.is_active AND (v.photo_media_id=p_id OR EXISTS
 (SELECT 1 FROM organizer.vendor_photos f WHERE f.vendor_id=v.id AND f.status='published' AND f.photo_media_id=p_id)));
$$;
REVOKE ALL ON FUNCTION organizer_private.media_published(uuid) FROM PUBLIC,anon;
GRANT EXECUTE ON FUNCTION organizer_private.media_published(uuid) TO authenticated,service_role;
NOTIFY pgrst,'reload schema';
COMMIT;
