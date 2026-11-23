-- After 202611060002. Package pricing and media are shared by Services and PDF.
BEGIN;

ALTER TABLE organizer.packages
  ADD COLUMN service_id uuid REFERENCES organizer.services(id) ON DELETE SET NULL,
  ADD COLUMN background_media_id uuid REFERENCES organizer.media_files(id) ON DELETE RESTRICT,
  ADD COLUMN price_from boolean NOT NULL DEFAULT false;
CREATE INDEX packages_service_idx ON organizer.packages(service_id);
CREATE INDEX packages_background_idx ON organizer.packages(background_media_id);

CREATE TABLE organizer.package_photos (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  package_id uuid NOT NULL REFERENCES organizer.packages(id) ON DELETE CASCADE,
  name varchar(150) NOT NULL CHECK(length(btrim(name)) > 0),
  photo_media_id uuid NOT NULL REFERENCES organizer.media_files(id) ON DELETE RESTRICT,
  caption varchar(1000),
  status text NOT NULL DEFAULT 'draft' CHECK(status IN ('draft','published')),
  sort_order integer NOT NULL DEFAULT 0 CHECK(sort_order >= 0),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX package_photos_parent_idx ON organizer.package_photos(package_id,sort_order,id);
CREATE INDEX package_photos_media_idx ON organizer.package_photos(photo_media_id);
ALTER TABLE organizer.package_photos ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON organizer.package_photos FROM PUBLIC,anon,authenticated;
GRANT SELECT,INSERT,UPDATE,DELETE ON organizer.package_photos TO authenticated;
GRANT ALL ON organizer.package_photos TO service_role;

INSERT INTO organizer.permissions(code,name,module)
SELECT 'package_photos.'||action,'Foto Paket - '||action,'package_photos'
FROM unnest(ARRAY['read','create','update','delete','publish']) AS action
ON CONFLICT(code) DO NOTHING;

CREATE POLICY package_photo_read ON organizer.package_photos FOR SELECT TO authenticated
  USING (organizer_private.has_permission('package_photos.read'));
CREATE POLICY package_photo_create ON organizer.package_photos FOR INSERT TO authenticated
  WITH CHECK (organizer_private.has_permission('package_photos.create'));
CREATE POLICY package_photo_update ON organizer.package_photos FOR UPDATE TO authenticated
  USING (organizer_private.has_permission('package_photos.update'))
  WITH CHECK (organizer_private.has_permission('package_photos.update'));
CREATE POLICY package_photo_delete ON organizer.package_photos FOR DELETE TO authenticated
  USING (organizer_private.has_permission('package_photos.delete'));

CREATE FUNCTION organizer_private.validate_package_image() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path='' AS $$
BEGIN
  IF TG_TABLE_NAME = 'packages' THEN
    PERFORM organizer_private.require_media(NEW.background_media_id,'image',NEW.status='published');
  ELSE
    PERFORM organizer_private.require_media(NEW.photo_media_id,'image',NEW.status='published');
  END IF;
  RETURN NEW;
END $$;
REVOKE ALL ON FUNCTION organizer_private.validate_package_image() FROM PUBLIC,anon,authenticated;
GRANT EXECUTE ON FUNCTION organizer_private.validate_package_image() TO service_role;
CREATE TRIGGER package_background_validate BEFORE INSERT OR UPDATE OF background_media_id,status ON organizer.packages
  FOR EACH ROW EXECUTE FUNCTION organizer_private.validate_package_image();
CREATE TRIGGER package_photo_validate BEFORE INSERT OR UPDATE ON organizer.package_photos
  FOR EACH ROW EXECUTE FUNCTION organizer_private.validate_package_image();
CREATE TRIGGER stamp BEFORE INSERT OR UPDATE ON organizer.package_photos
  FOR EACH ROW EXECUTE FUNCTION organizer_private.stamp();
CREATE TRIGGER publish_guard BEFORE INSERT OR UPDATE OR DELETE ON organizer.package_photos
  FOR EACH ROW EXECUTE FUNCTION organizer_private.guard_publish();

CREATE OR REPLACE FUNCTION organizer.list_data(p_module text,p_page integer DEFAULT 1,p_per_page integer DEFAULT 10,
 p_search text DEFAULT '',p_sort_by text DEFAULT NULL,p_sort_order text DEFAULT NULL,p_filters jsonb DEFAULT '{}')
RETURNS jsonb LANGUAGE plpgsql STABLE SECURITY INVOKER SET search_path='' AS $$
DECLARE cols text[]; search_cols text[]; filter_cols text[]; sort_col text; sort_direction text; q text; source_sql text; where_sql text:='true'; c text; n bigint; rows jsonb; pages bigint;
BEGIN
 IF p_module IS NULL OR NOT organizer_private.has_permission(CASE WHEN p_module='media_files' THEN 'media.read' ELSE p_module||'.read' END) THEN RAISE EXCEPTION 'Tidak memiliki izin membaca data' USING ERRCODE='42501'; END IF;
 CASE p_module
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
GRANT EXECUTE ON FUNCTION organizer.list_data(text,integer,integer,text,text,text,jsonb) TO authenticated;


CREATE OR REPLACE FUNCTION organizer.public_packages() RETURNS jsonb LANGUAGE sql STABLE SECURITY DEFINER SET search_path='' AS $$
 SELECT jsonb_build_object(
 'categories',(SELECT coalesce(jsonb_agg(jsonb_build_object('id',c.id,'name',c.name,'has_subcategories',c.has_subcategories,'sort_order',c.sort_order) ORDER BY c.sort_order,c.id),'[]'::jsonb) FROM organizer.package_categories c WHERE c.is_active),
 'subcategories',(SELECT coalesce(jsonb_agg(jsonb_build_object('id',s.id,'category_id',s.category_id,'name',s.name,'sort_order',s.sort_order) ORDER BY s.sort_order,s.id),'[]'::jsonb) FROM organizer.package_subcategories s JOIN organizer.package_categories c ON c.id=s.category_id WHERE s.is_active AND c.is_active),
 'packages',(SELECT coalesce(jsonb_agg(jsonb_build_object('id',p.id,'name',p.name,'category_id',p.category_id,'subcategory_id',p.subcategory_id,'package_kind',p.package_kind,'price',p.price,'price_from',p.price_from,'benefits',p.benefits,'sort_order',p.sort_order,
 'service_id',(SELECT sv.id FROM organizer.services sv WHERE sv.id=p.service_id AND sv.status='published'),
 'background_media_id',(SELECT m.id FROM organizer.media_files m WHERE m.id=p.background_media_id AND m.status='ready' AND m.kind='image'),
 'photos',(SELECT coalesce(jsonb_agg(jsonb_build_object('id',f.id,'name',f.name,'photo_media_id',f.photo_media_id,'caption',f.caption) ORDER BY f.sort_order,f.id),'[]'::jsonb)
 FROM organizer.package_photos f JOIN organizer.media_files fm ON fm.id=f.photo_media_id AND fm.status='ready' AND fm.kind='image'
 WHERE f.package_id=p.id AND f.status='published')) ORDER BY p.sort_order,p.id),'[]'::jsonb) FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id LEFT JOIN organizer.package_subcategories s ON s.id=p.subcategory_id WHERE p.status='published' AND c.is_active AND (p.subcategory_id IS NULL OR s.is_active)),
 'gallery',(SELECT coalesce(jsonb_agg(jsonb_build_object('id',g.id,'name',g.name,'category_id',g.category_id,'subcategory_id',g.subcategory_id,'photo_media_id',g.photo_media_id,'caption',g.caption,'sort_order',g.sort_order) ORDER BY g.sort_order,g.id),'[]'::jsonb) FROM organizer.package_gallery g JOIN organizer.package_categories c ON c.id=g.category_id LEFT JOIN organizer.package_subcategories s ON s.id=g.subcategory_id JOIN organizer.media_files m ON m.id=g.photo_media_id AND m.status='ready' AND m.kind='image' WHERE g.status='published' AND c.is_active AND (g.subcategory_id IS NULL OR s.is_active))
 );
$$;
REVOKE ALL ON FUNCTION organizer.public_packages() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION organizer.public_packages() TO anon,authenticated,service_role;
CREATE OR REPLACE FUNCTION organizer_private.media_published(p_id uuid) RETURNS boolean LANGUAGE sql STABLE SECURITY DEFINER SET search_path='' AS $$
 SELECT EXISTS(
  SELECT 1 FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
  LEFT JOIN organizer.package_subcategories s ON s.id=p.subcategory_id
  WHERE p.status='published' AND c.is_active AND (p.subcategory_id IS NULL OR s.is_active)
    AND (p.background_media_id=p_id OR EXISTS (
      SELECT 1 FROM organizer.package_photos f
      WHERE f.package_id=p.id AND f.status='published' AND f.photo_media_id=p_id
    ))
  UNION ALL
  SELECT 1 FROM organizer.testimonial_crew a JOIN organizer.testimonials t ON t.id=a.testimonial_id JOIN organizer.team_members c ON c.id=a.crew_id WHERE t.status='published' AND t.publication_consent AND c.status='published' AND p_id IN (a.photo_media_id,a.video_media_id)
  UNION ALL SELECT 1 FROM organizer.testimonial_crew a JOIN organizer.testimonials t ON t.id=a.testimonial_id JOIN organizer.team_members c ON c.id=a.crew_id JOIN organizer.media_files m ON m.id=a.video_media_id WHERE t.status='published' AND t.publication_consent AND c.status='published' AND m.poster_media_id=p_id
  UNION ALL
  SELECT 1 FROM organizer.package_gallery g JOIN organizer.package_categories c ON c.id=g.category_id LEFT JOIN organizer.package_subcategories s ON s.id=g.subcategory_id WHERE g.photo_media_id=p_id AND g.status='published' AND c.is_active AND (g.subcategory_id IS NULL OR s.is_active)
  UNION ALL
  SELECT 1 FROM organizer.site_settings WHERE status='published' AND p_id IN (logo_media_id,hero_video_id,hero_poster_id)
  UNION ALL SELECT 1 FROM organizer.services WHERE status='published' AND image_media_id=p_id
  UNION ALL SELECT 1 FROM organizer.team_members WHERE status='published' AND photo_media_id=p_id
  UNION ALL SELECT 1 FROM organizer.testimonials WHERE status='published' AND publication_consent AND p_id IN (photo_media_id,video_media_id)
  UNION ALL SELECT 1 FROM organizer.site_settings s JOIN organizer.media_files m ON m.id=s.hero_video_id WHERE s.status='published' AND m.poster_media_id=p_id
  UNION ALL SELECT 1 FROM organizer.testimonials t JOIN organizer.media_files m ON m.id=t.video_media_id WHERE t.status='published' AND t.publication_consent AND m.poster_media_id=p_id
 );
$$;


NOTIFY pgrst, 'reload schema';
COMMIT;
