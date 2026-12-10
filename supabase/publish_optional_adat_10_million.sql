-- Adds published informational sections only. No change to base prices or package variants.
-- This is not an interactive add-on selector or an automatic price calculation.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE x jsonb;
BEGIN
 FOR x IN SELECT value FROM jsonb_array_elements($targets$[{"id": "a8c9341b-8804-59ca-819e-788e2baafccf", "name": "Minimalis", "section_id": "cca4fc87-3997-565a-9c7a-fc9f2ca7ca70"}, {"id": "af246677-c719-57db-a47d-41735d1b2388", "name": "Intimate", "section_id": "39d9d722-30df-561c-92e0-86f5ecd7fe4f"}, {"id": "059d87a1-414b-5ba8-a300-c919ccdd8d0b", "name": "Luxury", "section_id": "9c75a7d4-f265-568f-beef-db3003a1fc59"}, {"id": "ceedc0c6-41bb-59bb-b5c6-2720b3ce43fd", "name": "Platinum", "section_id": "921f0ab5-46af-56e0-8360-d29e82f48fdf"}, {"id": "512b6d54-992e-5ae1-aa16-58f8bc76b201", "name": "Premium", "section_id": "f1a1ad09-5490-5e3d-91e4-1cccdac4db47"}]$targets$::jsonb) LOOP
  IF NOT EXISTS(SELECT 1 FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
    WHERE p.id=(x->>'id')::uuid AND lower(btrim(c.name))='nasional'
      AND p.package_kind='non_venue' AND p.catering_source='none') THEN
   RAISE EXCEPTION 'Paket Nasional % tanpa venue/catering belum ditemukan. Transaksi dibatalkan.',x->>'name';
  END IF;
  IF EXISTS(SELECT 1 FROM organizer.package_sections WHERE id=(x->>'section_id')::uuid AND package_id<>(x->>'id')::uuid) THEN
   RAISE EXCEPTION 'ID rincian sudah dipakai paket lain.';
  END IF;
  INSERT INTO organizer.package_sections(id,package_id,name,benefits,sort_order,status)
  VALUES((x->>'section_id')::uuid,(x->>'id')::uuid,'Tambahan Opsional — Paket Adat Rp10.000.000',
   $benefits$["Opsional: tambahan Rp10.000.000 di luar harga dasar paket.", "Dekorasi tematik (yang didapat sesuai paket awal).", "Makeup & busana adat.", "Melati adat.", "Upacara adat/tarian-tarian pengiring.", "Alat kelengkapan prosesi adat.", "MC adat.", "Jika tambahan ini dipilih, total adalah harga dasar paket + Rp10.000.000. Venue dan catering tetap tidak termasuk."]$benefits$::jsonb,50,'published')
  ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,benefits=EXCLUDED.benefits,sort_order=EXCLUDED.sort_order,status='published';
 END LOOP;
END $seed$;
COMMIT;
SELECT p.name AS paket,p.price AS harga_dasar,p.price+10000000 AS total_jika_memilih_tambahan_adat,s.status
FROM organizer.packages p JOIN organizer.package_sections s ON s.package_id=p.id
WHERE s.id IN (SELECT (x->>'section_id')::uuid FROM jsonb_array_elements($targets$[{"id": "a8c9341b-8804-59ca-819e-788e2baafccf", "name": "Minimalis", "section_id": "cca4fc87-3997-565a-9c7a-fc9f2ca7ca70"}, {"id": "af246677-c719-57db-a47d-41735d1b2388", "name": "Intimate", "section_id": "39d9d722-30df-561c-92e0-86f5ecd7fe4f"}, {"id": "059d87a1-414b-5ba8-a300-c919ccdd8d0b", "name": "Luxury", "section_id": "9c75a7d4-f265-568f-beef-db3003a1fc59"}, {"id": "ceedc0c6-41bb-59bb-b5c6-2720b3ce43fd", "name": "Platinum", "section_id": "921f0ab5-46af-56e0-8360-d29e82f48fdf"}, {"id": "512b6d54-992e-5ae1-aa16-58f8bc76b201", "name": "Premium", "section_id": "f1a1ad09-5490-5e3d-91e4-1cccdac4db47"}]$targets$::jsonb) x)
ORDER BY p.price;
