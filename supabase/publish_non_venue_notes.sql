-- Adds and publishes the 7 Non Venue notes for existing Nasional Bronze/Ruby/Diamond only.
-- Run in Supabase SQL Editor. Missing packages abort the entire transaction.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $patch$
DECLARE
 item jsonb;
 package_key uuid;
 note_items jsonb := $notes$["Bebas dipakai di mana saja", "Belum termasuk biaya sewa venue & charge-charge", "Seluruh biaya yang berkaitan dengan venue ditanggung oleh klien", "Konfirmasi ketersediaan slot & booking tanggal langsung dikonfirmasi ke pihak venue OLEH KLIEN", "Segala tarikan / biaya lain-lain yang ditarik di akhir acara (apabila ada) bukan tanggung jawab vendor", "Jam kerja vendor maksimal 6 jam (5 jam acara & 1 jam clear up)", "Area luar Jakarta dikenakan charge transport"]$notes$::jsonb;
BEGIN
 FOR item IN SELECT value FROM jsonb_array_elements($targets$[{"package_id": "5eb6b381-598a-5f33-8e62-d6b2cfc91501", "name": "Bronze Non Venue", "section_id": "d8c4a6a1-f08a-5654-840d-9e152f470a9c"}, {"package_id": "eaf0b211-7c64-57b8-85a2-db545fb478fb", "name": "Ruby Non Venue", "section_id": "27afacee-1389-55f8-932b-96b519c100dc"}, {"package_id": "25c7e9ce-aa99-57fb-b177-f35dc5185cf7", "name": "Diamond Non Venue", "section_id": "fd525c52-b802-584d-bc88-8a3e9d1e5a10"}]$targets$::jsonb) LOOP
   SELECT p.id INTO package_key FROM organizer.packages p
   JOIN organizer.package_categories c ON c.id=p.category_id
   WHERE lower(btrim(c.name))='nasional' AND p.package_kind='non_venue'
     AND (p.id=(item->>'package_id')::uuid OR lower(btrim(p.name))=lower(item->>'name'))
   ORDER BY (p.id=(item->>'package_id')::uuid) DESC,p.id LIMIT 1;
   IF package_key IS NULL THEN
     RAISE EXCEPTION 'Paket Nasional % belum ditemukan. Jalankan seed paket terlebih dahulu.',item->>'name';
   END IF;
   IF EXISTS (SELECT 1 FROM organizer.package_sections WHERE id=(item->>'section_id')::uuid AND package_id<>package_key) THEN
     RAISE EXCEPTION 'ID catatan sudah digunakan paket lain.';
   END IF;
   INSERT INTO organizer.package_sections(id,package_id,name,benefits,sort_order,status)
   VALUES ((item->>'section_id')::uuid,package_key,'Ketentuan Non Venue',note_items,8,'published')
   ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,benefits=EXCLUDED.benefits,
     sort_order=EXCLUDED.sort_order,status=EXCLUDED.status;
 END LOOP;
END $patch$;
COMMIT;
SELECT p.name,s.name AS kelompok,s.status,jsonb_array_length(s.benefits) AS jumlah_catatan
FROM organizer.package_sections s JOIN organizer.packages p ON p.id=s.package_id
JOIN organizer.package_categories c ON c.id=p.category_id
WHERE lower(btrim(c.name))='nasional' AND s.id IN
(SELECT (x->>'section_id')::uuid FROM jsonb_array_elements($targets$[{"package_id": "5eb6b381-598a-5f33-8e62-d6b2cfc91501", "name": "Bronze Non Venue", "section_id": "d8c4a6a1-f08a-5654-840d-9e152f470a9c"}, {"package_id": "eaf0b211-7c64-57b8-85a2-db545fb478fb", "name": "Ruby Non Venue", "section_id": "27afacee-1389-55f8-932b-96b519c100dc"}, {"package_id": "25c7e9ce-aa99-57fb-b177-f35dc5185cf7", "name": "Diamond Non Venue", "section_id": "fd525c52-b802-584d-bc88-8a3e9d1e5a10"}]$targets$::jsonb) x);
