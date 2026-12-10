-- Hotel & Resto All In 100 pax: 35 venue offers, published.
-- Requires migration 202612070001_package_catering_source.sql.
-- Nasional, without subcategory. Corrects this Hotel 100 pax offer if previously placed under Adat / Batak.
-- Does not change Bronze/Ruby/Diamond, other Adat offers, or Hotel 200/300 pax.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE
 data jsonb := $data${
  "id": "8a40515f-0b0c-5ed9-8901-2b3c28186e30",
  "name": "Hotel & Resto 100 pax",
  "variants": [
    {
      "name": "Hotel Cordela Senen",
      "price": 53850000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Hotel Cordela Senen",
      "id": "9f5b7307-59eb-5220-9d1a-a61d223f03fe"
    },
    {
      "name": "H! Hotel Senen",
      "price": 53850000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "H! Hotel Senen",
      "id": "7c2fc6ad-69d7-5c86-b746-4d5e277bfceb"
    },
    {
      "name": "Hotel 88 Fatmawati",
      "price": 53850000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Hotel 88 Fatmawati",
      "id": "dfa22be7-e36c-57cb-be45-958b3f1ca3da"
    },
    {
      "name": "Sotis Pejompongan",
      "price": 62250000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Sotis Pejompongan",
      "id": "484694db-b530-531a-aa39-7104d9114f48"
    },
    {
      "name": "Daima Norwood",
      "price": 62850000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Daima Norwood",
      "id": "fad12f0c-8f6e-52fe-936f-ed013cb43340"
    },
    {
      "name": "Hotel Ibis Tamarin",
      "price": 53750000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Hotel Ibis Tamarin",
      "id": "3589df6e-056c-5833-aae7-d81a6f44f7ff"
    },
    {
      "name": "Posto Dormire Hotel",
      "price": 63750000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Posto Dormire Hotel",
      "id": "7f659891-b608-5bc1-acdd-24a32aae31d2"
    },
    {
      "name": "Hotel Diradja",
      "price": 65250000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Hotel Diradja",
      "id": "7d70639b-2ff0-5b16-9954-0c04af4e4523"
    },
    {
      "name": "Fieris",
      "price": 70500000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Fieris",
      "id": "1f60e84c-a92a-5211-9f79-5cc427afd6e9"
    },
    {
      "name": "Hotel Harper MT Haryono",
      "price": 77750000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Hotel Harper MT Haryono",
      "id": "2e026420-598b-557f-bc6a-d1c4442a9ff4"
    },
    {
      "name": "Whiz Poin Simatupang",
      "price": 79750000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Whiz Poin Simatupang",
      "id": "9fba5c64-2181-5f35-8594-ac11a6bdd777"
    },
    {
      "name": "Tjikini Lima",
      "price": 82750000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Tjikini Lima",
      "id": "b7717336-0b3d-597b-a341-1b869a47ed53"
    },
    {
      "name": "Santika Kelapa Gading",
      "price": 88250000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Santika Kelapa Gading",
      "id": "f9933f9f-7818-53d4-ab69-42d5900bdd17"
    },
    {
      "name": "El Royal",
      "price": 88750000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "El Royal",
      "id": "291221e0-c225-5c14-b530-fd6413fd8ed1"
    },
    {
      "name": "Hotel Manhattan",
      "price": 93750000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Hotel Manhattan",
      "id": "3eec1224-7623-595b-9b93-f9ece29f78ed"
    },
    {
      "name": "Hotel Sunlake",
      "price": 93250000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Hotel Sunlake",
      "id": "5ca8b18d-9b37-53fd-8c2b-726f7ee29854"
    },
    {
      "name": "Swissbell Pondok Indah",
      "price": 108000000,
      "pax": 150,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Swissbell Pondok Indah",
      "id": "344d6bfe-8413-5ed7-95b5-36d46e18c439"
    },
    {
      "name": "Resto Ayam Kriwil",
      "price": 60500000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Resto Ayam Kriwil",
      "id": "d6ff55e2-4188-5f26-a320-a361d9bb8088"
    },
    {
      "name": "Resto Griyo Kulo",
      "price": 60500000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Resto Griyo Kulo",
      "id": "6f6a611c-8ecb-5b9b-a553-3cf3e28700b4"
    },
    {
      "name": "Handayani Prima",
      "price": 60500000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Handayani Prima",
      "id": "eb7ff2f7-def6-51fb-9ff0-6d9a530cf4bf"
    },
    {
      "name": "Resto Bale Bengong",
      "price": 60500000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Resto Bale Bengong",
      "id": "9b336f79-3076-57ab-9830-7636b1439a57"
    },
    {
      "name": "Wajan Sunda",
      "price": 60500000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Wajan Sunda",
      "id": "cece6a79-6ae0-51bf-b2d4-1a1a6373f89a"
    },
    {
      "name": "Terasa Culinary",
      "price": 70750000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Terasa Culinary",
      "id": "8b327d44-018e-56a7-a2d2-7bc97a6bf7fa"
    },
    {
      "name": "Batavia Marina",
      "price": 123000000,
      "pax": 100,
      "region": "Belum dicantumkan",
      "notes": "Kelompok Hotel & Resto 100 pax",
      "venue": "Batavia Marina",
      "id": "28f966ee-a74e-536b-8b8f-e7f26b64dadf"
    },
    {
      "name": "Hotel Maxone HI",
      "price": 53850000,
      "pax": 100,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Hotel Maxone HI",
      "id": "95dd221c-7e8e-51a5-9ca8-041e1aed5fde"
    },
    {
      "name": "Bumbu Desa HI",
      "price": 60450000,
      "pax": 100,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Bumbu Desa HI",
      "id": "1f0166a0-933e-5491-938d-b67bbc8bc4bb"
    },
    {
      "name": "Riung Tenda HI",
      "price": 60450000,
      "pax": 100,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Riung Tenda HI",
      "id": "1a34a41f-a8c1-59ad-b839-44d304b58a81"
    },
    {
      "name": "Ikan Bakar Cianjur HI",
      "price": 60450000,
      "pax": 100,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Ikan Bakar Cianjur HI",
      "id": "a4f5ae93-5954-51ac-95b8-bc6f5bb79783"
    },
    {
      "name": "Aston Imperial",
      "price": 67750000,
      "pax": 100,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Aston Imperial",
      "id": "dbb3379d-eab0-5a68-9154-ca8969fb187b"
    },
    {
      "name": "Amaroosa Grande",
      "price": 67450000,
      "pax": 100,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Amaroosa Grande",
      "id": "777111c0-0b08-56fc-b677-54ffd3fd956d"
    },
    {
      "name": "Pendopo Uti",
      "price": 70500000,
      "pax": 100,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Pendopo Uti",
      "id": "0ab263b7-efb1-598f-aee8-c4a714fa6994"
    },
    {
      "name": "Omah Kebon",
      "price": 72750000,
      "pax": 100,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Omah Kebon",
      "id": "7573de1b-37bc-5ca7-9dcd-5ece47da3e40"
    },
    {
      "name": "Kebon Ulin",
      "price": 74200000,
      "pax": 100,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Kebon Ulin",
      "id": "532f6639-d7c1-5b5d-a6b4-019ea2d62255"
    },
    {
      "name": "Kemang Pratama Sport Club",
      "price": 83400000,
      "pax": 100,
      "region": "Bekasi",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Kemang Pratama Sport Club",
      "id": "4a286201-bfea-5d2d-b0a9-968b9e30c629"
    },
    {
      "name": "Joglo House (Tangsel)",
      "price": 80500000,
      "pax": 100,
      "region": "Tangsel",
      "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
      "venue": "Joglo House (Tangsel)",
      "id": "77a09842-69f6-5db2-bcef-6fbd6185c0c4"
    }
  ],
  "price": 53750000,
  "sections": [
    {
      "id": "0578f70c-9a01-5bc8-86d7-8f95b19eb7fe",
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
      "id": "e44335ef-218e-5d8d-9eda-b2fe6f14a9bb",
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
      "id": "28d45367-d5e4-5f14-a9a2-618e44b0c4ca",
      "name": "Dokumentasi",
      "benefits": [
        "Unlimited shoot",
        "All file editing",
        "Video cinematic sosmed",
        "Album kolase"
      ]
    },
    {
      "id": "eea0cdb1-4123-57c6-b718-b32e83c7085e",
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
      "id": "0967af42-c6a4-3e02-8876-9d16a0cf6f63",
      "name": "Venue & Catering",
      "benefits": [
        "Venue sudah termasuk dalam paket.",
        "Catering disediakan oleh hotel/resto yang dipilih.",
        "Menu catering mengikuti ketentuan dan pilihan menu hotel/resto yang dipilih, bukan menu Catering Bronze.",
        "Harga yang tercantum adalah total harga paket sesuai venue dan jumlah pax, bukan tambahan atas harga paket Non Venue.",
        "Pilihan standar untuk 100 pax. Swissbell Pondok Indah untuk 150 pax sesuai daftar harga."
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
 VALUES(pkg,data->>'name',cat,child,'all_in',53750000,true,'venue',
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

 IF n<>35 THEN RAISE EXCEPTION 'Pilihan venue tidak lengkap.'; END IF;
END $seed$;
COMMIT;
SELECT p.name,c.name AS kategori,s.name AS subkategori,p.status,p.catering_source,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.status='published') AS pilihan_venue
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
LEFT JOIN organizer.package_subcategories s ON s.id=p.subcategory_id
WHERE p.id='8a40515f-0b0c-5ed9-8901-2b3c28186e30';
