-- Publish the existing Nasional catalog for review, including Hotel & Resto.
-- Run in Supabase SQL Editor. Keeps all stored prices unchanged.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);

CREATE TEMP TABLE national_preview_targets ON COMMIT DROP AS
SELECT p.id,p.category_id,p.subcategory_id
FROM organizer.packages p
JOIN organizer.package_categories c ON c.id=p.category_id
WHERE lower(btrim(c.name))='nasional'
  AND EXISTS(SELECT 1 FROM organizer.package_variants v WHERE v.package_id=p.id)
  AND lower(btrim(p.name)) IN (
    'bronze','bronze non venue','ruby','ruby non venue','diamond','diamond non venue',
    'hotel & resto 100 pax','hotel & resto 200 pax','hotel & resto 300 pax',
    'all in package ruby','diamond gedung premium'
  );

DO $$ BEGIN
 IF NOT EXISTS(SELECT 1 FROM national_preview_targets) THEN
  RAISE EXCEPTION 'Belum ada paket Nasional dengan pilihan harga. Periksa data seed terlebih dahulu.';
 END IF;
END $$;

UPDATE organizer.package_categories SET is_active=true
WHERE id IN (SELECT category_id FROM national_preview_targets);
UPDATE organizer.package_subcategories SET is_active=true
WHERE id IN (SELECT subcategory_id FROM national_preview_targets);

UPDATE organizer.package_sections SET status='published'
WHERE package_id IN (SELECT id FROM national_preview_targets);
UPDATE organizer.package_variants SET status='published'
WHERE package_id IN (SELECT id FROM national_preview_targets);
UPDATE organizer.package_vendors SET status='published'
WHERE package_id IN (SELECT id FROM national_preview_targets);
UPDATE organizer.package_photos f SET status='published'
WHERE f.package_id IN (SELECT id FROM national_preview_targets)
 AND EXISTS(SELECT 1 FROM organizer.media_files m WHERE m.id=f.photo_media_id AND m.kind='image' AND m.status='ready');
UPDATE organizer.packages SET status='published'
WHERE id IN (SELECT id FROM national_preview_targets);

SELECT p.name,p.package_kind,p.status,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.status='published') AS pilihan_harga,
 (SELECT count(*) FROM organizer.package_sections s WHERE s.package_id=p.id AND s.status='published') AS kelompok_rincian
FROM organizer.packages p JOIN national_preview_targets t ON t.id=p.id
ORDER BY p.sort_order,p.id;

COMMIT;
