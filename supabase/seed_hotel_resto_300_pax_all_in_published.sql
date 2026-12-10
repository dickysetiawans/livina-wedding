-- Hotel & Resto All In 300 pax: 34 venue offers, published.
-- Requires migration 202612070001_package_catering_source.sql.
-- Nasional, without subcategory. Corrects this Hotel 300 pax offer if previously placed under Adat / Batak.
-- Does not change Bronze/Ruby/Diamond, other Adat offers, or Hotel 100/200 pax.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE
 data jsonb := $data${
  "id": "052735fc-53b1-5599-baf3-3fcda0422a9d",
  "name": "Hotel & Resto 300 pax",
  "variants": [
    {
      "name": "DERICH GARDEN",
      "price": 82750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "DERICH GARDEN",
      "id": "dadddb63-3370-5f36-8fd7-e4c0541a4d4b"
    },
    {
      "name": "Roemah Polonia",
      "price": 80000000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Roemah Polonia",
      "id": "ebf473ad-4531-5ddc-9cfd-69b86a507385"
    },
    {
      "name": "H! Hotel Senen",
      "price": 90500000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "H! Hotel Senen",
      "id": "fd185eab-e34e-5d03-87f6-ac46a2a4a396"
    },
    {
      "name": "Hotel Ibis Tamarin",
      "price": 90950000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Hotel Ibis Tamarin",
      "id": "d1e6bc29-fd82-5730-a32e-36a999bacbd1"
    },
    {
      "name": "Hotel Cordela Senen",
      "price": 96750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Hotel Cordela Senen",
      "id": "5714d5e4-e21c-588a-942d-62e801c4c16f"
    },
    {
      "name": "Hotel 88 Fatmawati",
      "price": 97750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Hotel 88 Fatmawati",
      "id": "3c887964-da40-5d4c-b38b-2e84a33deccc"
    },
    {
      "name": "Sotis Pejompongan",
      "price": 99500000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Sotis Pejompongan",
      "id": "5a5a35ae-fc58-5a18-b1e9-d37a85b0ef6e"
    },
    {
      "name": "Daima Norwood",
      "price": 102850000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Daima Norwood",
      "id": "a9af79ec-0d86-5763-86da-5699b29a28ae"
    },
    {
      "name": "Posto Dormire Hotel",
      "price": 104250000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Posto Dormire Hotel",
      "id": "3bb152ba-ce72-5763-ba32-c055b827227f"
    },
    {
      "name": "Hotel Diradja",
      "price": 113750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Hotel Diradja",
      "id": "dbc72e28-73b4-5869-b165-b98a5207a7a6"
    },
    {
      "name": "Fieris",
      "price": 125250000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Fieris",
      "id": "37f6b39d-31ce-5d0e-af0a-416095a93df1"
    },
    {
      "name": "Leisure Inn",
      "price": 120750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Leisure Inn",
      "id": "2dda286c-9bf1-508f-83bd-f067c6c2b50e"
    },
    {
      "name": "Harper MT Haryono",
      "price": 170750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Harper MT Haryono",
      "id": "532a86a3-e7c7-5335-a9ea-1da0ebcab8d5"
    },
    {
      "name": "Whiz Poin Simatupang",
      "price": 134750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Whiz Poin Simatupang",
      "id": "599e0860-3b20-5e34-a735-013185cae814"
    },
    {
      "name": "Santika Kelapa Gading",
      "price": 139500000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Santika Kelapa Gading",
      "id": "a7d4ecff-420a-5791-83ba-6efbd7088337"
    },
    {
      "name": "Santika Bintaro",
      "price": 182500000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Santika Bintaro",
      "id": "8ea74258-5ed1-5882-bfaa-0ec3fc5d2cb9"
    },
    {
      "name": "Santika Slipi",
      "price": 182750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Santika Slipi",
      "id": "cdf0079f-74b2-55df-bd6c-d4f5d4b1bbec"
    },
    {
      "name": "El Royal",
      "price": 185750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "El Royal",
      "id": "d3f4b6f9-7128-59cd-a706-0e5629ac0c7a"
    },
    {
      "name": "Hotel Manhattan",
      "price": 215250000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Hotel Manhattan",
      "id": "73d67895-edb9-5192-8661-6f9808441a2d"
    },
    {
      "name": "Hotel Sunlake",
      "price": 205750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Hotel Sunlake",
      "id": "d8505dc1-1172-598c-82c4-2f7f102edaa5"
    },
    {
      "name": "Swissbell Pondok Indah",
      "price": 205750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Swissbell Pondok Indah",
      "id": "e1458a92-3171-5142-8b10-0b277cde2b8c"
    },
    {
      "name": "Studio DK97",
      "price": 107000000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Studio DK97",
      "id": "5b123cb1-5c94-53b2-9616-ccb6219184b4"
    },
    {
      "name": "Resto Bale Bengong",
      "price": 90750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Resto Bale Bengong",
      "id": "8821d2a3-3c27-54aa-85a3-7f705229f951"
    },
    {
      "name": "Resto Griyo Kulo",
      "price": 90750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Resto Griyo Kulo",
      "id": "4c8590ff-9140-5ff9-9604-2324850acea3"
    },
    {
      "name": "Arosa Hotel",
      "price": 190000000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Arosa Hotel",
      "id": "b0719ce5-a642-5db4-a4f8-59c829e55dd4"
    },
    {
      "name": "Casakhasa Bistro",
      "price": 140450000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Casakhasa Bistro",
      "id": "b9719162-3c06-54f3-9584-a797b59861d7"
    },
    {
      "name": "Batavia Marina",
      "price": 220750000,
      "pax": 300,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 300 pax",
      "venue": "Batavia Marina",
      "id": "c09a4177-9a1c-58ef-a82b-edfa4fe8d536"
    },
    {
      "name": "Kebon Ulin",
      "price": 99500000,
      "pax": 250,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
      "venue": "Kebon Ulin",
      "id": "8961a15a-2658-55ea-9eba-f7e78cdd81d9"
    },
    {
      "name": "Pendopo Uti",
      "price": 106750000,
      "pax": 300,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
      "venue": "Pendopo Uti",
      "id": "72f31108-14bf-52cd-b860-69fcb8963a0f"
    },
    {
      "name": "Omah Kebon",
      "price": 106750000,
      "pax": 300,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
      "venue": "Omah Kebon",
      "id": "f5983744-ffdb-5c16-9a26-6c2fc55a6d87"
    },
    {
      "name": "Kemang Pratama",
      "price": 112250000,
      "pax": 300,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
      "venue": "Kemang Pratama",
      "id": "b2f03f3d-fa37-5826-ae7c-81360cae6039"
    },
    {
      "name": "Amaroosa Grande",
      "price": 155850000,
      "pax": 300,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
      "venue": "Amaroosa Grande",
      "id": "ce751f19-06fc-5676-8c1d-b99ddd0a7a88"
    },
    {
      "name": "Aston Imperial",
      "price": 155450000,
      "pax": 300,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
      "venue": "Aston Imperial",
      "id": "23d78b94-754a-5a02-acae-0ee47e898ef6"
    },
    {
      "name": "Joglo House (Tangsel)",
      "price": 110750000,
      "pax": 300,
      "region": "Tangsel",
      "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
      "venue": "Joglo House (Tangsel)",
      "id": "a4a1af96-f780-52b6-baba-2ce28319aa75"
    }
  ],
  "price": 80000000,
  "sections": [
    {
      "id": "a87a5449-0a23-5042-871b-94b98db31e74",
      "name": "Makeup & Busana",
      "benefits": [
        "Makeup akad CPW",
        "1 pasang busana akad",
        "Retouch Resepsi",
        "1 pasang busana resepsi",
        "Rias & busana ibu 2 orang",
        "Busana bapak 2 orang",
        "Rias & busana penerima tamu 2 orang"
      ]
    },
    {
      "id": "73d09f8e-a1c6-5b0b-a1f0-4fe6170a1e4b",
      "name": "Dekorasi",
      "benefits": [
        "Backdrop pelaminan maks 6 m",
        "1 set sofa pengantin",
        "minigarden",
        "Setting akad",
        "Standing flower di pelaminan",
        "Hiasan jalan pengantin",
        "pagar VIP",
        "pergola/gate",
        "Karpet",
        "Lighting"
      ]
    },
    {
      "id": "788c9585-8c06-5d33-8ba1-b3c90528cbf5",
      "name": "Dokumentasi",
      "benefits": [
        "Unlimited shoot",
        "All file editing",
        "Video cinematic sosmed",
        "Album kolase"
      ]
    },
    {
      "id": "bf594391-d04c-5351-8fda-9e57593083eb",
      "name": "Bonus",
      "benefits": [
        "Entertainment (singer & keyboard)",
        "WO",
        "MC",
        "Hias seserahan",
        "Henna",
        "Wedding Sign",
        "Kotak angpao",
        "Kotak cincin",
        "Handbouquet"
      ]
    },
    {
      "id": "98ff5506-0c03-c275-68d4-e85e662d78d6",
      "name": "Venue & Catering",
      "benefits": [
        "Venue sudah termasuk dalam paket.",
        "Catering disediakan oleh hotel/resto yang dipilih.",
        "Menu catering mengikuti ketentuan dan pilihan menu hotel/resto yang dipilih, bukan menu Catering Bronze.",
        "Harga yang tercantum adalah total harga paket sesuai venue dan jumlah pax, bukan tambahan atas harga paket Non Venue.",
        "Pilihan standar untuk 300 pax. Kebon Ulin untuk 250 pax sesuai daftar harga."
      ]
    }
  ]
}$data$::jsonb;
 cat uuid; child uuid; pkg uuid; venue_key uuid; x jsonb; n integer;
BEGIN
 INSERT INTO organizer.package_categories(name,has_subcategories,sort_order)
 VALUES('Nasional',false,0) ON CONFLICT DO NOTHING;
 SELECT id INTO cat FROM organizer.package_categories WHERE lower(btrim(name))='nasional';
 IF (SELECT has_subcategories FROM organizer.package_categories WHERE id=cat) THEN
   RAISE EXCEPTION 'Kategori Nasional memakai subkategori. Periksa pengaturan kategori sebelum menjalankan query ini.';
 END IF;
 child:=NULL;
 IF EXISTS(SELECT 1 FROM organizer.packages p
   JOIN organizer.package_categories c ON c.id=p.category_id
   LEFT JOIN organizer.package_subcategories sc ON sc.id=p.subcategory_id
   WHERE p.id=(data->>'id')::uuid
     AND NOT (lower(btrim(c.name))='nasional'
       OR (lower(btrim(c.name))='adat' AND lower(btrim(coalesce(sc.name,'')))='batak'))) THEN
   RAISE EXCEPTION 'ID paket digunakan kategori lain; transaksi dibatalkan.';
 END IF;
 SELECT p.id INTO pkg FROM organizer.packages p
 JOIN organizer.package_categories c ON c.id=p.category_id
 LEFT JOIN organizer.package_subcategories sc ON sc.id=p.subcategory_id
 WHERE (lower(btrim(c.name))='nasional'
   OR (lower(btrim(c.name))='adat' AND lower(btrim(coalesce(sc.name,'')))='batak'))
 AND (p.id=(data->>'id')::uuid OR lower(btrim(p.name))=lower(data->>'name'))
 ORDER BY (p.id=(data->>'id')::uuid) DESC,p.id LIMIT 1;
 pkg:=coalesce(pkg,(data->>'id')::uuid);
 INSERT INTO organizer.packages(id,name,category_id,subcategory_id,package_kind,price,price_from,catering_source,benefits,sort_order,status)
 VALUES(pkg,data->>'name',cat,child,'all_in',80000000,true,'venue',
 '["Makeup & Busana","Dekorasi","Dokumentasi","Bonus","Venue & Catering"]'::jsonb,
 (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages),'published')
 ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,category_id=EXCLUDED.category_id,
 subcategory_id=EXCLUDED.subcategory_id,package_kind='all_in',price=EXCLUDED.price,
 price_from=true,catering_source='venue',benefits=EXCLUDED.benefits,status='published';
 n:=0;
 FOR x IN SELECT value FROM jsonb_array_elements(data->'sections') LOOP
  IF EXISTS(SELECT 1 FROM organizer.package_sections WHERE id=(x->>'id')::uuid AND package_id<>pkg) THEN
   RAISE EXCEPTION 'ID rincian sudah digunakan paket lain.';
  END IF;
  INSERT INTO organizer.package_sections(id,package_id,name,benefits,review_note,sort_order,status)
  VALUES((x->>'id')::uuid,pkg,x->>'name',x->'benefits','',n,'published')
  ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,benefits=EXCLUDED.benefits,
    review_note='',sort_order=EXCLUDED.sort_order,status='published';
  n:=n+1;
 END LOOP;
 -- Replace legacy catering/non-venue explanations on this offer with the confirmed specification.
 UPDATE organizer.package_sections SET status='draft'
 WHERE package_id=pkg AND id NOT IN
 (SELECT (z->>'id')::uuid FROM jsonb_array_elements(data->'sections') z)
 AND (name IN ('Informasi Hotel & Resto','Ketentuan Non Venue')
   OR name ILIKE '%catering%' OR name ILIKE '%dessert%' OR name ILIKE '%gubukan%' OR name ILIKE '%makanan akad%');
 n:=0;
 FOR x IN SELECT value FROM jsonb_array_elements(data->'variants') LOOP
  SELECT id INTO venue_key FROM organizer.venues
   WHERE lower(btrim(name))=lower(btrim(x->>'venue'))
    AND lower(btrim(region))=lower(btrim(x->>'region')) ORDER BY id LIMIT 1;
  venue_key:=coalesce(venue_key,md5('20261123:venue:'||lower(x->>'venue')||':'||(x->>'region'))::uuid);
  INSERT INTO organizer.venues(id,name,region,sort_order)
  VALUES(venue_key,x->>'venue',x->>'region',n) ON CONFLICT(id) DO NOTHING;
  IF EXISTS(SELECT 1 FROM organizer.package_variants WHERE id=(x->>'id')::uuid AND package_id<>pkg) THEN
   RAISE EXCEPTION 'ID pilihan venue sudah dipakai paket lain.';
  END IF;
  INSERT INTO organizer.package_variants(id,package_id,name,pax,venue_id,price,notes,sort_order,status)
  VALUES((x->>'id')::uuid,pkg,x->>'name',(x->>'pax')::integer,venue_key,(x->>'price')::bigint,
   'Harga total All In termasuk venue. Catering mengikuti hotel/resto yang dipilih.',n,'published')
  ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,pax=EXCLUDED.pax,venue_id=EXCLUDED.venue_id,
   price=EXCLUDED.price,notes=EXCLUDED.notes,sort_order=EXCLUDED.sort_order,status='published';
  n:=n+1;
 END LOOP;
 UPDATE organizer.package_categories SET is_active=true WHERE id=cat;

 IF n<>34 THEN RAISE EXCEPTION 'Pilihan venue tidak lengkap.'; END IF;
END $seed$;
COMMIT;
SELECT p.name,c.name AS kategori,s.name AS subkategori,p.status,p.catering_source,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.status='published') AS pilihan_venue
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
LEFT JOIN organizer.package_subcategories s ON s.id=p.subcategory_id
WHERE p.id='052735fc-53b1-5599-baf3-3fcda0422a9d';
