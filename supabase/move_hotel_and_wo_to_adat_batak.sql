-- Use this short correction if the Hotel / WO confirmation query was already executed.
-- Corrects classification to Adat / Batak while preserving existing prices and content.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $move$
DECLARE adat_key uuid; batak_key uuid; uses_children boolean;
BEGIN
 INSERT INTO organizer.package_categories(name,has_subcategories,sort_order) VALUES('Adat',true,1) ON CONFLICT DO NOTHING;
 SELECT id,has_subcategories INTO adat_key,uses_children FROM organizer.package_categories WHERE lower(btrim(name))='adat';
 IF NOT uses_children THEN
  RAISE EXCEPTION 'Kategori Adat harus menggunakan subkategori untuk menempatkan paket di Batak.';
 END IF;
 INSERT INTO organizer.package_subcategories(category_id,name,sort_order) VALUES(adat_key,'Batak',0) ON CONFLICT DO NOTHING;
 SELECT id INTO STRICT batak_key FROM organizer.package_subcategories WHERE category_id=adat_key AND lower(btrim(name))='batak';
 UPDATE organizer.package_categories SET is_active=true WHERE id=adat_key;
 UPDATE organizer.package_subcategories SET is_active=true WHERE id=batak_key;
 UPDATE organizer.packages p SET category_id=adat_key,subcategory_id=batak_key
 WHERE
  (
   p.name IN ('Hotel & Resto 100 pax','Hotel & Resto 200 pax','Hotel & Resto 300 pax')
   AND (p.category_id IN (SELECT id FROM organizer.package_categories WHERE lower(btrim(name))='nasional')
     OR (p.category_id=adat_key AND p.subcategory_id=batak_key))
  )
  OR p.id='20261109-0002-4000-8000-000000000001'
  OR (
   p.price IN (8500000,9000000)
   AND lower(btrim(p.name)) IN ('wo full day','wo crew full day','wo full day – crew on the day batak','wo full day - crew on the day batak','3m + resepsi adat','3m + resepsi adat - wo crew full day')
   AND (p.category_id IN (SELECT id FROM organizer.package_categories WHERE lower(btrim(name))='nasional')
     OR (p.category_id=adat_key AND p.subcategory_id=batak_key))
  );
END $move$;
COMMIT;

SELECT p.name,c.name AS category,s.name AS subcategory,p.price,p.status
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
JOIN organizer.package_subcategories s ON s.id=p.subcategory_id
WHERE lower(btrim(c.name))='adat' AND lower(btrim(s.name))='batak'
 AND p.name IN ('Hotel & Resto 100 pax','Hotel & Resto 200 pax','Hotel & Resto 300 pax','WO Full Day')
ORDER BY p.name,p.id;
