-- Bronze Non Venue: all 47 benefit items and 6 price choices from the supplied image.
-- Uses existing category/subcategory. Set the two inputs below before running.
-- Run in Supabase SQL Editor after the complete package catalog migration.
-- Publishes the package, all 9 source sections (54 items), and all 6 source pax prices.
-- Re-running synchronizes the same source IDs without duplicating rows.
-- Does not delete Nasional packages, Adat packages, photos, or other catalog data.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE
  category_name text := 'Nasional';
  subcategory_name text := NULL; -- Example: 'Sunda'. Leave NULL if category has no subcategories.
  category_key uuid;
  subcategory_key uuid;
  package_key uuid;
  category_uses_children boolean;
  section jsonb;
  variant jsonb;
  item_order integer;
  data jsonb := $bronze${
  "id": "5eb6b381-598a-5f33-8e62-d6b2cfc91501",
  "name": "Bronze Non Venue",
  "sections": [
    {
      "id": "9c9d1d8d-003f-5936-bdf1-82599d757645",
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
      "id": "b25103d3-13ad-593f-9373-4ffe4337c914",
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
      "id": "6c74893f-1858-5464-bbe5-936f017db975",
      "name": "Dokumentasi",
      "benefits": [
        "Unlimited shoot",
        "All file editing",
        "Video cinematic sosmed",
        "Album kolase"
      ]
    },
    {
      "id": "1db272df-aedd-596e-b6e7-1a41b4cdcc57",
      "name": "Catering Tipe Bronze",
      "benefits": [
        "Nasi",
        "Soup",
        "Olahan Ayam atau ikan",
        "Sayuran",
        "Menu pendamping",
        "Kerupuk",
        "Aqua"
      ]
    },
    {
      "id": "81b8a84a-ea68-54d9-8b72-00bfa1e5f1dd",
      "name": "Dessert 50%",
      "benefits": [
        "Puding",
        "Buah potong",
        "Softdrink"
      ]
    },
    {
      "id": "4b83318f-5bc0-515c-b409-37f4763e3b13",
      "name": "Gubukan 60% dari total pax (pilihan)",
      "benefits": [
        "Laksa",
        "Siomay",
        "Bakso",
        "Bakwan Malang",
        "Sate ayam"
      ]
    },
    {
      "id": "c4c6e4f2-2db6-5b1e-9e0c-e4a63c921cbc",
      "name": "Makanan akad (pilih salah satu)",
      "benefits": [
        "Soto ayam",
        "Lontong sayur"
      ]
    },
    {
      "id": "07f4f97e-6442-59a7-8861-c6d2224ca8c8",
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
      "id": "d8c4a6a1-f08a-5654-840d-9e152f470a9c",
      "name": "Ketentuan Non Venue",
      "benefits": [
        "Bebas dipakai di mana saja",
        "Belum termasuk biaya sewa venue & charge-charge",
        "Seluruh biaya yang berkaitan dengan venue ditanggung oleh klien",
        "Konfirmasi ketersediaan slot & booking tanggal langsung dikonfirmasi ke pihak venue OLEH KLIEN",
        "Segala tarikan / biaya lain-lain yang ditarik di akhir acara (apabila ada) bukan tanggung jawab vendor",
        "Jam kerja vendor maksimal 6 jam (5 jam acara & 1 jam clear up)",
        "Area luar Jakarta dikenakan charge transport"
      ]
    }
  ],
  "variants": [
    {
      "name": "300 pax",
      "pax": 300,
      "price": 59500000,
      "id": "ea91ee11-d168-572a-b735-f0c3f0d4ba20"
    },
    {
      "name": "400 pax",
      "pax": 400,
      "price": 64750000,
      "id": "c43ea5ff-7e08-5f6a-b519-4d55a39ec2ba"
    },
    {
      "name": "500 pax",
      "pax": 500,
      "price": 69700000,
      "id": "8e28e5ba-dc58-5c73-945e-e598b771bee4"
    },
    {
      "name": "600 pax",
      "pax": 600,
      "price": 78500000,
      "id": "ae5b8302-eded-5555-9370-f0506d39a062"
    },
    {
      "name": "800 pax",
      "pax": 800,
      "price": 94500000,
      "id": "9dc67064-68d4-5e72-b6ce-39a9b8c8e2f6"
    },
    {
      "name": "1000 pax",
      "pax": 1000,
      "price": 99500000,
      "id": "90c44076-feee-5242-a3d3-066b8a879823"
    }
  ]
}$bronze$::jsonb;
BEGIN
 SELECT id,has_subcategories INTO category_key,category_uses_children
 FROM organizer.package_categories
 WHERE lower(btrim(name))=lower(btrim(category_name));
 IF category_key IS NULL THEN
   RAISE EXCEPTION 'Kategori "%" belum ditemukan. Isi category_name sesuai kategori yang sudah dibuat.', category_name;
 END IF;
 IF category_uses_children THEN
   SELECT id INTO subcategory_key FROM organizer.package_subcategories
   WHERE category_id=category_key AND lower(btrim(name))=lower(btrim(subcategory_name));
   IF subcategory_key IS NULL THEN
     RAISE EXCEPTION 'Kategori "%" memakai subkategori. Isi subcategory_name dengan subkategori yang sudah dibuat.',category_name;
   END IF;
 ELSIF nullif(btrim(subcategory_name),'') IS NOT NULL THEN
   RAISE EXCEPTION 'Kategori ini tidak memakai subkategori. Set subcategory_name menjadi NULL.';
 END IF;
 IF EXISTS(SELECT 1 FROM organizer.packages WHERE id=(data->>'id')::uuid
   AND (category_id<>category_key OR subcategory_id IS DISTINCT FROM subcategory_key)) THEN
   RAISE EXCEPTION 'Bronze dari seed sebelumnya berada di kategori berbeda. Periksa kategori paket sebelum menjalankan seed ini.';
 END IF;
 SELECT id INTO package_key FROM organizer.packages
 WHERE category_id=category_key AND subcategory_id IS NOT DISTINCT FROM subcategory_key
 AND (id=(data->>'id')::uuid OR lower(btrim(name))=lower(data->>'name'))
 ORDER BY (id=(data->>'id')::uuid) DESC,id LIMIT 1;
 package_key:=coalesce(package_key,(data->>'id')::uuid);
 INSERT INTO organizer.packages(id,name,category_id,subcategory_id,package_kind,price,price_from,benefits,sort_order,status)
 VALUES(package_key,data->>'name',category_key,subcategory_key,'non_venue',59500000,true,
 (SELECT jsonb_agg(s->>'name') FROM jsonb_array_elements(data->'sections') s),
 (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages),'published')
 ON CONFLICT(id) DO UPDATE SET
 name=EXCLUDED.name, package_kind=EXCLUDED.package_kind,
 price=EXCLUDED.price, price_from=EXCLUDED.price_from, benefits=EXCLUDED.benefits, status=EXCLUDED.status;
 item_order:=0;
 FOR section IN SELECT value FROM jsonb_array_elements(data->'sections') LOOP
   IF EXISTS(SELECT 1 FROM organizer.package_sections WHERE id=(section->>'id')::uuid AND package_id<>package_key) THEN
     RAISE EXCEPTION 'ID rincian Bronze sudah dipakai paket lain.';
   END IF;
   INSERT INTO organizer.package_sections(id,package_id,name,benefits,sort_order,status)
   VALUES((section->>'id')::uuid,package_key,section->>'name',section->'benefits',item_order,'published')
   ON CONFLICT(id) DO UPDATE SET
 name=EXCLUDED.name, benefits=EXCLUDED.benefits, sort_order=EXCLUDED.sort_order, status=EXCLUDED.status;
   item_order:=item_order+1;
 END LOOP;
 item_order:=0;
 FOR variant IN SELECT value FROM jsonb_array_elements(data->'variants') LOOP
   IF EXISTS(SELECT 1 FROM organizer.package_variants WHERE id=(variant->>'id')::uuid AND package_id<>package_key) THEN
     RAISE EXCEPTION 'ID harga Bronze sudah dipakai paket lain.';
   END IF;
   INSERT INTO organizer.package_variants(id,package_id,name,pax,price,sort_order,status)
   VALUES((variant->>'id')::uuid,package_key,variant->>'name',(variant->>'pax')::integer,(variant->>'price')::bigint,item_order,'published')
   ON CONFLICT(id) DO UPDATE SET
 name=EXCLUDED.name, pax=EXCLUDED.pax, price=EXCLUDED.price,
 venue_id=NULL, sort_order=EXCLUDED.sort_order, status=EXCLUDED.status;
   item_order:=item_order+1;
 END LOOP;
 UPDATE organizer.package_categories SET is_active=true WHERE id=category_key;
 IF subcategory_key IS NOT NULL THEN
   UPDATE organizer.package_subcategories SET is_active=true WHERE id=subcategory_key;
 END IF;
 IF (SELECT count(*) FROM organizer.package_sections
     WHERE package_id=package_key AND status='published'
       AND id IN (SELECT (x->>'id')::uuid FROM jsonb_array_elements(data->'sections') x)) <> 9
 OR (SELECT count(*) FROM organizer.package_variants
     WHERE package_id=package_key AND status='published' AND venue_id IS NULL
       AND id IN (SELECT (x->>'id')::uuid FROM jsonb_array_elements(data->'variants') x)) <> 6 THEN
   RAISE EXCEPTION 'Publikasi Bronze tidak lengkap; transaksi dibatalkan.';
 END IF;
 RAISE NOTICE 'Bronze Nasional Non Venue terbit: 9 kelompok, 54 butir, 6 pilihan pax.';
END $seed$;
COMMIT;

-- Verify the complete saved data after the transaction.
SELECT p.id,p.name,c.name AS category,s.name AS subcategory,p.status,
 (SELECT count(*) FROM organizer.package_sections d WHERE d.package_id=p.id AND d.status='published') AS kelompok_rincian,
 (SELECT coalesce(sum(jsonb_array_length(d.benefits)),0) FROM organizer.package_sections d WHERE d.package_id=p.id AND d.status='published') AS jumlah_benefit,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.status='published') AS pilihan_harga
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
LEFT JOIN organizer.package_subcategories s ON s.id=p.subcategory_id
WHERE p.id='5eb6b381-598a-5f33-8e62-d6b2cfc91501' OR lower(btrim(p.name))='bronze non venue';
