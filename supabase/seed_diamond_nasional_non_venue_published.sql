-- Diamond Non Venue: all 47 benefit items and 6 price choices from the supplied image.
-- Uses existing category/subcategory. Set the two inputs below before running.
-- Run in Supabase SQL Editor after the complete package catalog migration.
-- Publishes the package, all 9 source sections (71 items), and all 6 source pax prices.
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
  data jsonb := $diamond${
  "id": "25c7e9ce-aa99-57fb-b177-f35dc5185cf7",
  "name": "Diamond Non Venue",
  "sections": [
    {
      "id": "6014386a-6d9e-580f-a0eb-fc5173e32b04",
      "name": "Makeup & Busana",
      "benefits": [
        "Makeup akad CPW",
        "1 pasang busana akad",
        "Retouch Resepsi",
        "1 pasang busana resepsi",
        "Rias & busana ibu 2 orang",
        "Busana bapak 2 orang",
        "Rias & busana penerima tamu 4 orang"
      ]
    },
    {
      "id": "de3cb2e5-e1f7-5030-bb16-7dd6c3ecf413",
      "name": "Dekorasi",
      "benefits": [
        "Backdrop pelaminan maks 10 m",
        "1 set sofa pengantin",
        "minigarden",
        "Setting akad",
        "Standing flower di pelaminan",
        "Hiasan jalan pengantin",
        "gazebo kaki 4",
        "lantai akrilik bawah gazebo",
        "backdrop entertainment",
        "backdrop penerima tamu",
        "backdrop photo area",
        "pagar VIP",
        "phn mapple",
        "pergola/gate",
        "Karpet",
        "Lighting"
      ]
    },
    {
      "id": "31741251-66e4-5ce8-a8f9-58ae4fb16769",
      "name": "Dokumentasi",
      "benefits": [
        "Unlimited shoot",
        "All file editing",
        "Video cinematic sosmed",
        "Album kolase"
      ]
    },
    {
      "id": "ecbdc9ce-0c94-58f7-bb55-54b61d01c183",
      "name": "Catering Tipe Diamond",
      "benefits": [
        "Nasi putih",
        "Sop ayam",
        "Olahan ayam",
        "Olahan seafood",
        "Olahan daging",
        "Sambal goreng kentang/mie goreng",
        "Sayuran",
        "Kerupuk",
        "Air putih",
        "Sambal"
      ]
    },
    {
      "id": "cb4df8f6-d296-5777-9df4-439848ec40ca",
      "name": "Dessert 50%",
      "benefits": [
        "Puding potong",
        "Cake mini",
        "Softdrink",
        "Buah potong"
      ]
    },
    {
      "id": "83e3cecc-ecdc-5564-a21e-35d2782bd869",
      "name": "Gubukan 60% dari total pax (pilihan)",
      "benefits": [
        "Batagor",
        "Siomay",
        "Bakso",
        "Bakwan Malang",
        "Sate ayam",
        "Pempek Palembang",
        "Ketupat sayur"
      ]
    },
    {
      "id": "3a4d8775-b9fe-5058-bb17-dd8f4a46baba",
      "name": "Makanan akad (pilih salah satu)",
      "benefits": [
        "Soto ayam",
        "Soto Kudus",
        "Soto Betawi",
        "Lontong cap go meh",
        "Empal gentong",
        "Pempek Palembang",
        "Ketupat sayur"
      ]
    },
    {
      "id": "7224c0a0-1de9-594b-bcf5-163c30e53205",
      "name": "Bonus",
      "benefits": [
        "Entertainment (mini akustik)",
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
      "id": "fd525c52-b802-584d-bc88-8a3e9d1e5a10",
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
      "price": 92500000,
      "id": "0a51bb93-c634-5eb1-a0a0-c61e40bd91cc"
    },
    {
      "name": "400 pax",
      "pax": 400,
      "price": 101750000,
      "id": "5219c19c-5fb9-5d17-8897-29daae1fb01b"
    },
    {
      "name": "500 pax",
      "pax": 500,
      "price": 109500000,
      "id": "e96a67a5-1cdc-5c57-9559-65131c6dc31e"
    },
    {
      "name": "600 pax",
      "pax": 600,
      "price": 116500000,
      "id": "1ad14763-81a6-5672-bbb9-3b013404cddf"
    },
    {
      "name": "800 pax",
      "pax": 800,
      "price": 133500000,
      "id": "8f07cfc4-67fd-5a93-bd31-08b562fb54de"
    },
    {
      "name": "1000 pax",
      "pax": 1000,
      "price": 149500000,
      "id": "3f76db32-b0db-551a-8979-fc84db8f51a3"
    }
  ]
}$diamond$::jsonb;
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
   RAISE EXCEPTION 'Diamond dari seed sebelumnya berada di kategori berbeda. Periksa kategori paket sebelum menjalankan seed ini.';
 END IF;
 SELECT id INTO package_key FROM organizer.packages
 WHERE category_id=category_key AND subcategory_id IS NOT DISTINCT FROM subcategory_key
 AND (id=(data->>'id')::uuid OR lower(btrim(name))=lower(data->>'name'))
 ORDER BY (id=(data->>'id')::uuid) DESC,id LIMIT 1;
 package_key:=coalesce(package_key,(data->>'id')::uuid);
 INSERT INTO organizer.packages(id,name,category_id,subcategory_id,package_kind,price,price_from,benefits,sort_order,status)
 VALUES(package_key,data->>'name',category_key,subcategory_key,'non_venue',92500000,true,
 (SELECT jsonb_agg(s->>'name') FROM jsonb_array_elements(data->'sections') s),
 (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages),'published')
 ON CONFLICT(id) DO UPDATE SET
 name=EXCLUDED.name, package_kind=EXCLUDED.package_kind,
 price=EXCLUDED.price, price_from=EXCLUDED.price_from, benefits=EXCLUDED.benefits, status=EXCLUDED.status;
 item_order:=0;
 FOR section IN SELECT value FROM jsonb_array_elements(data->'sections') LOOP
   IF EXISTS(SELECT 1 FROM organizer.package_sections WHERE id=(section->>'id')::uuid AND package_id<>package_key) THEN
     RAISE EXCEPTION 'ID rincian Diamond sudah dipakai paket lain.';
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
     RAISE EXCEPTION 'ID harga Diamond sudah dipakai paket lain.';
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
   RAISE EXCEPTION 'Publikasi Diamond tidak lengkap; transaksi dibatalkan.';
 END IF;
 RAISE NOTICE 'Diamond Nasional Non Venue terbit: 9 kelompok, 71 butir, 6 pilihan pax.';
END $seed$;
COMMIT;

-- Verify the complete saved data after the transaction.
SELECT p.id,p.name,c.name AS category,s.name AS subcategory,p.status,
 (SELECT count(*) FROM organizer.package_sections d WHERE d.package_id=p.id AND d.status='published') AS kelompok_rincian,
 (SELECT coalesce(sum(jsonb_array_length(d.benefits)),0) FROM organizer.package_sections d WHERE d.package_id=p.id AND d.status='published') AS jumlah_benefit,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.status='published') AS pilihan_harga
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
LEFT JOIN organizer.package_subcategories s ON s.id=p.subcategory_id
WHERE p.id='25c7e9ce-aa99-57fb-b177-f35dc5185cf7' OR lower(btrim(p.name))='diamond non venue';
