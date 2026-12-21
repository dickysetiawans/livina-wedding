-- Configurable public site identity; existing Instagram is retained where its URL is valid.
BEGIN;
ALTER TABLE organizer.site_settings
 ADD COLUMN instagram_username varchar(31) CHECK(instagram_username IS NULL OR instagram_username ~ '^@?[A-Za-z0-9._]{1,30}$'),
 ADD COLUMN seo_site_name varchar(100), ADD COLUMN seo_title varchar(200), ADD COLUMN seo_description varchar(500),
 ADD COLUMN favicon_media_id uuid REFERENCES organizer.media_files(id) ON DELETE RESTRICT;
UPDATE organizer.site_settings s SET instagram_username=(
 SELECT substring(l.url from '^https?://(?:www\.)?instagram\.com/([A-Za-z0-9._]{1,30})/?(?:[?#].*)?$')
 FROM organizer.social_links l WHERE l.platform='instagram' AND l.status='published'
 AND l.url ~ '^https?://(?:www\.)?instagram\.com/[A-Za-z0-9._]{1,30}/?(?:[?#].*)?$'
 ORDER BY l.sort_order,l.id LIMIT 1);
CREATE FUNCTION organizer_private.validate_site_favicon() RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path='' AS $$
BEGIN PERFORM organizer_private.require_media(NEW.favicon_media_id,'image',NEW.status='published'); RETURN NEW; END $$;
REVOKE ALL ON FUNCTION organizer_private.validate_site_favicon() FROM PUBLIC,anon,authenticated;
CREATE TRIGGER favicon_validate BEFORE INSERT OR UPDATE ON organizer.site_settings FOR EACH ROW EXECUTE FUNCTION organizer_private.validate_site_favicon();
ALTER FUNCTION organizer_private.media_published(uuid) RENAME TO media_published_before_site_identity;
CREATE FUNCTION organizer_private.media_published(p_id uuid) RETURNS boolean LANGUAGE sql STABLE SECURITY DEFINER SET search_path='' AS $$
 SELECT organizer_private.media_published_before_site_identity(p_id) OR EXISTS
 (SELECT 1 FROM organizer.site_settings s WHERE s.status='published' AND s.favicon_media_id=p_id);
$$;
REVOKE ALL ON FUNCTION organizer_private.media_published(uuid) FROM PUBLIC,anon;
GRANT EXECUTE ON FUNCTION organizer_private.media_published(uuid) TO authenticated,service_role;
NOTIFY pgrst,'reload schema';
COMMIT;
