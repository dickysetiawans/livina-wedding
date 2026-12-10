-- Hotel & Resto All In 200 pax: 34 venue offers, published.
-- Requires migration 202612070001_package_catering_source.sql.
-- Nasional, without subcategory. Corrects this Hotel 200 pax offer if previously placed under Adat / Batak.
-- Does not change Bronze/Ruby/Diamond, other Adat offers, or Hotel 100/300 pax.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE
 data jsonb := $data${
  "id": "10e5c735-3a82-5243-bb03-a0c949f7823a",
  "name": "Hotel & Resto 200 pax",
  "variants": [
    {
      "name": "H! Hotel Senen",
      "price": 73500000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "H! Hotel Senen",
      "id": "114b3474-6edd-5728-b324-4378bae3da9c"
    },
    {
      "name": "Hotel Tamarin",
      "price": 73950000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Hotel Tamarin",
      "id": "875c8e81-7e3c-594e-8ad2-7be748c2aa7b"
    },
    {
      "name": "Hotel Cordela Senen",
      "price": 76750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Hotel Cordela Senen",
      "id": "3f6bfb11-f4d6-5dc1-9806-2dbc41503354"
    },
    {
      "name": "Hotel Sotis Pejompongan",
      "price": 88750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Hotel Sotis Pejompongan",
      "id": "abfe8d7e-38d6-5b2c-8db8-86419c8f4bfe"
    },
    {
      "name": "Hotel 88 Fatmawati",
      "price": 80750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Hotel 88 Fatmawati",
      "id": "aa7a6fff-54c4-5ce5-a675-9ab88e41f7e7"
    },
    {
      "name": "Daima Norwood",
      "price": 86950000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Daima Norwood",
      "id": "03344c95-0ca5-5b7a-a51f-55eee3aa08a7"
    },
    {
      "name": "Posto Dormire Hotel",
      "price": 89250000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Posto Dormire Hotel",
      "id": "6212d2a5-4798-575a-8c2c-38b0d906abee"
    },
    {
      "name": "Hotel Diradja",
      "price": 89450000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Hotel Diradja",
      "id": "6aec12a8-69d8-5b34-bb57-8d56b9914f08"
    },
    {
      "name": "Fieris",
      "price": 97750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Fieris",
      "id": "92ecdaac-07ce-5af5-8b7e-21978057e691"
    },
    {
      "name": "Hotel Harper MT Haryono",
      "price": 107750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Hotel Harper MT Haryono",
      "id": "2ea931b8-b73f-5cc5-b80b-a9ca5386554c"
    },
    {
      "name": "Whiz Poin Simatupang",
      "price": 107450000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Whiz Poin Simatupang",
      "id": "f71da819-5997-548f-9fe8-d7532acc6b07"
    },
    {
      "name": "Santika Kelapa Gading",
      "price": 126750000,
      "pax": 250,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Santika Kelapa Gading",
      "id": "619ff347-34c0-5403-b9fa-a29e6e82835b"
    },
    {
      "name": "El Royal",
      "price": 131750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "El Royal",
      "id": "6371529f-2896-5032-b5e5-011eaf5a77c6"
    },
    {
      "name": "Hotel Manhattan",
      "price": 137250000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Hotel Manhattan",
      "id": "f78fa420-8c7e-5f6e-a346-ce7b45cc4bc4"
    },
    {
      "name": "Hotel Sunlake",
      "price": 137750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Hotel Sunlake",
      "id": "8c944bb8-5f80-50b8-b437-25cfe6a43f42"
    },
    {
      "name": "Swissbell Pondok Indah",
      "price": 137750000,
      "pax": 250,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Swissbell Pondok Indah",
      "id": "073b2e34-e8c6-5202-b2b8-447eae691d4e"
    },
    {
      "name": "Studio DK",
      "price": 87500000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Studio DK",
      "id": "1e2c8034-3c70-5dd0-956b-d06a7702369c"
    },
    {
      "name": "Resto Griyo Kulo",
      "price": 78750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Resto Griyo Kulo",
      "id": "343866d3-deaa-529a-bec6-2057098719ed"
    },
    {
      "name": "Resto Bale Bengong",
      "price": 78750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Resto Bale Bengong",
      "id": "fff315d2-17cb-52a0-a670-5b20fc7034d2"
    },
    {
      "name": "Handayani Prima",
      "price": 78750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Handayani Prima",
      "id": "a77160b2-61ab-54d6-a58e-1918c3f7292c"
    },
    {
      "name": "Resto Ayam Kriwil",
      "price": 68600000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Resto Ayam Kriwil",
      "id": "5a438df4-9f20-55a6-abd6-797360ec8423"
    },
    {
      "name": "Wajan Sunda",
      "price": 83250000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Wajan Sunda",
      "id": "44c8968e-26b6-57f0-b276-08e6d0bbf5d9"
    },
    {
      "name": "Bale Nusa",
      "price": 110500000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Bale Nusa",
      "id": "59a7f918-ff4c-57d7-892a-41696774f4d8"
    },
    {
      "name": "Batavia Marina",
      "price": 143750000,
      "pax": 200,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 200 pax",
      "venue": "Batavia Marina",
      "id": "5ecebc7e-e7a9-5bc1-82b9-22461c3603d4"
    },
    {
      "name": "Hotel Maxone HI",
      "price": 73850000,
      "pax": 200,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
      "venue": "Hotel Maxone HI",
      "id": "73271808-7012-5ce7-b41d-b012383d073e"
    },
    {
      "name": "Bumbu Desa HI",
      "price": 78500000,
      "pax": 200,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
      "venue": "Bumbu Desa HI",
      "id": "289ba9d4-a072-5ed9-8bd7-78bdfe891f4e"
    },
    {
      "name": "Riung Tenda HI",
      "price": 82450000,
      "pax": 200,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
      "venue": "Riung Tenda HI",
      "id": "dfe17627-be41-5ab5-994d-7f7ddfd994d1"
    },
    {
      "name": "Pendopo Uti",
      "price": 84750000,
      "pax": 200,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
      "venue": "Pendopo Uti",
      "id": "78899a71-0ed0-5e60-a4b1-40c2c6a43957"
    },
    {
      "name": "Kebon Ulin",
      "price": 89400000,
      "pax": 200,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
      "venue": "Kebon Ulin",
      "id": "7cbfdf4f-f6da-5c5f-85ed-4eddb5e91e6c"
    },
    {
      "name": "Omah Kebon",
      "price": 91850000,
      "pax": 200,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
      "venue": "Omah Kebon",
      "id": "5076a92a-5750-58af-9498-d75ffb960bec"
    },
    {
      "name": "Kemang Pratama",
      "price": 99500000,
      "pax": 200,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
      "venue": "Kemang Pratama",
      "id": "5622049e-ffb2-5986-9e9e-747a04c539e2"
    },
    {
      "name": "Amaroosa Grande",
      "price": 112850000,
      "pax": 200,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
      "venue": "Amaroosa Grande",
      "id": "497d3b10-5343-5c5d-8198-9378f20ae31a"
    },
    {
      "name": "Aston Imperial",
      "price": 113500000,
      "pax": 200,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
      "venue": "Aston Imperial",
      "id": "6fe5e84c-124e-5ad9-8098-2dd497f1f5aa"
    },
    {
      "name": "Joglo House (Tangsel)",
      "price": 90400000,
      "pax": 200,
      "region": "Tangsel",
      "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
      "venue": "Joglo House (Tangsel)",
      "id": "bab8f833-577a-5156-8e22-c48ad5af1aff"
    }
  ],
  "price": 68600000,
  "sections": [
    {
      "id": "c6f1b11f-7fcc-5e95-9e85-59a0d338479b",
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
      "id": "98ed9938-bbdb-542d-b443-67df95c0a854",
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
      "id": "0377b37c-0adf-5201-8439-c0f1c9cc7150",
      "name": "Dokumentasi",
      "benefits": [
        "Unlimited shoot",
        "All file editing",
        "Video cinematic sosmed",
        "Album kolase"
      ]
    },
    {
      "id": "a2d3a2ab-a747-52a0-a7ca-a9fe011ae91c",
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
      "id": "38d4e1ad-e779-b916-4096-e29ac6a1cbce",
      "name": "Venue & Catering",
      "benefits": [
        "Venue sudah termasuk dalam paket.",
        "Catering disediakan oleh hotel/resto yang dipilih.",
        "Menu catering mengikuti ketentuan dan pilihan menu hotel/resto yang dipilih, bukan menu Catering Bronze.",
        "Harga yang tercantum adalah total harga paket sesuai venue dan jumlah pax, bukan tambahan atas harga paket Non Venue.",
        "Pilihan standar untuk 200 pax. Santika Kelapa Gading dan Swissbell Pondok Indah untuk 250 pax sesuai daftar harga."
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
 VALUES(pkg,data->>'name',cat,child,'all_in',68600000,true,'venue',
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
WHERE p.id='10e5c735-3a82-5243-bb03-a0c949f7823a';
