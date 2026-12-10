-- Update existing standalone All In Diamond Gedung Premium to 300 pax.
-- Prices, photos and other packages are unchanged.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $patch$
DECLARE package_key uuid := '22c54e8c-3680-558e-a528-f4cdb1bf2f9b';
BEGIN
 IF NOT EXISTS(SELECT 1 FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
   WHERE p.id=package_key AND p.package_kind='all_in' AND lower(btrim(c.name))='nasional') THEN
   RAISE EXCEPTION 'Paket All In Diamond Gedung Premium Nasional belum ditemukan. Transaksi dibatalkan.';
 END IF;
 IF (SELECT count(*) FROM organizer.package_variants WHERE package_id=package_key)<>11 THEN
   RAISE EXCEPTION 'Jumlah pilihan venue bukan 11. Periksa data sebelum memperbarui.';
 END IF;
 UPDATE organizer.package_variants SET pax=300,
   notes='Harga total All In termasuk venue dan catering dari venue. 300 pax.',status='published'
 WHERE package_id=package_key;
 UPDATE organizer.package_sections SET benefits=$notes$["Sewa venue sudah termasuk dalam harga paket.", "Catering disediakan oleh venue yang dipilih.", "Menu catering mengikuti venue yang dipilih, bukan menu Catering Diamond Non Venue.", "Harga setiap pilihan venue adalah total harga paket All In, tidak ditambahkan dengan harga Diamond Non Venue.", "Seluruh pilihan venue dalam paket ini untuk 300 pax."]$notes$::jsonb,status='published'
 WHERE package_id=package_key AND id='a22362c4-ea8c-5cfa-af81-01e8138ea7b6';
 UPDATE organizer.packages SET status='published' WHERE id=package_key;
END $patch$;
COMMIT;
SELECT p.name AS paket,v.name AS venue,v.pax,v.price,v.status
FROM organizer.package_variants v JOIN organizer.packages p ON p.id=v.package_id
WHERE p.id='22c54e8c-3680-558e-a528-f4cdb1bf2f9b' ORDER BY v.sort_order,v.id;
