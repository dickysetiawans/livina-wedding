-- Ruby Non Venue: all 52 benefit items and 6 price choices from the supplied image.
-- Uses existing category/subcategory. Set the two inputs below before running.
-- Run in Supabase SQL Editor after the complete package catalog migration.
-- Publishes the package, all 9 source sections (59 items), and all 6 source pax prices.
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
  data jsonb := $ruby${
  "id": "eaf0b211-7c64-57b8-85a2-db545fb478fb",
  "name": "Ruby Non Venue",
  "sections": [
    {
      "id": "cc7e11d6-4450-52e9-8d2e-85ca6dcda0c3",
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
      "id": "96e1aafb-66ec-5345-8d63-211412d739ce",
      "name": "Dekorasi",
      "benefits": [
        "Backdrop pelaminan maks 8 m",
        "1 set sofa pengantin",
        "minigarden",
        "Setting akad",
        "Standing flower di pelaminan",
        "Hiasan jalan pengantin",
        "gazebo kaki 4",
        "pagar VIP",
        "backdrop entertainment",
        "backdrop penerima tamu",
        "backdrop photo area",
        "pergola/gate",
        "Karpet",
        "Lighting"
      ]
    },
    {
      "id": "4e094983-a2ba-54e7-91eb-b5ca03628869",
      "name": "Dokumentasi",
      "benefits": [
        "Unlimited shoot",
        "All file editing",
        "Video cinematic sosmed",
        "Album kolase"
      ]
    },
    {
      "id": "6ad081dd-47f2-5240-b85d-bc9c95b9bebc",
      "name": "Catering Tipe Ruby",
      "benefits": [
        "Nasi",
        "Soup",
        "Olahan Ayam",
        "Olahan Daging atau Ikan",
        "Sayuran",
        "Menu pendamping",
        "Kerupuk",
        "Air mineral"
      ]
    },
    {
      "id": "6677d32a-7584-5df7-b111-9f85796a32ba",
      "name": "Dessert 50%",
      "benefits": [
        "Puding",
        "Buah potong",
        "Softdrink"
      ]
    },
    {
      "id": "91809ba8-bd2d-59e1-9cd0-43a642510079",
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
      "id": "55d5dfa7-8a7a-54a9-a3e4-a96af0276c7f",
      "name": "Makanan akad (pilih salah satu)",
      "benefits": [
        "Soto ayam",
        "Lontong sayur"
      ]
    },
    {
      "id": "51e09148-1a88-5c35-a8b5-54af3f795122",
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
      "id": "27afacee-1389-55f8-932b-96b519c100dc",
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
      "price": 68500000,
      "id": "4cbdf6ab-f150-548b-8a86-8f7927f69884"
    },
    {
      "name": "400 pax",
      "pax": 400,
      "price": 77750000,
      "id": "aa603854-f8c1-5c52-a9dc-bbf6964ccf36"
    },
    {
      "name": "500 pax",
      "pax": 500,
      "price": 84700000,
      "id": "d5f703f6-036b-5e18-a576-bb42c878d6aa"
    },
    {
      "name": "600 pax",
      "pax": 600,
      "price": 93500000,
      "id": "c3451cdf-b987-5a65-879d-c05e3aa4f501"
    },
    {
      "name": "800 pax",
      "pax": 800,
      "price": 108500000,
      "id": "39936dff-1a57-546a-b3d8-48de94ac1f1a"
    },
    {
      "name": "1000 pax",
      "pax": 1000,
      "price": 119500000,
      "id": "7408e310-38bd-5e3c-84c8-e1dce05d4f0b"
    }
  ]
}$ruby$::jsonb;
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
   RAISE EXCEPTION 'Ruby dari seed sebelumnya berada di kategori berbeda. Periksa kategori paket sebelum menjalankan seed ini.';
 END IF;
 SELECT id INTO package_key FROM organizer.packages
 WHERE category_id=category_key AND subcategory_id IS NOT DISTINCT FROM subcategory_key
 AND (id=(data->>'id')::uuid OR lower(btrim(name))=lower(data->>'name'))
 ORDER BY (id=(data->>'id')::uuid) DESC,id LIMIT 1;
 package_key:=coalesce(package_key,(data->>'id')::uuid);
 INSERT INTO organizer.packages(id,name,category_id,subcategory_id,package_kind,price,price_from,benefits,sort_order,status)
 VALUES(package_key,data->>'name',category_key,subcategory_key,'non_venue',68500000,true,
 (SELECT jsonb_agg(s->>'name') FROM jsonb_array_elements(data->'sections') s),
 (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages),'published')
 ON CONFLICT(id) DO UPDATE SET
 name=EXCLUDED.name, package_kind=EXCLUDED.package_kind,
 price=EXCLUDED.price, price_from=EXCLUDED.price_from, benefits=EXCLUDED.benefits, status=EXCLUDED.status;
 item_order:=0;
 FOR section IN SELECT value FROM jsonb_array_elements(data->'sections') LOOP
   IF EXISTS(SELECT 1 FROM organizer.package_sections WHERE id=(section->>'id')::uuid AND package_id<>package_key) THEN
     RAISE EXCEPTION 'ID rincian Ruby sudah dipakai paket lain.';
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
     RAISE EXCEPTION 'ID harga Ruby sudah dipakai paket lain.';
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
   RAISE EXCEPTION 'Publikasi Ruby tidak lengkap; transaksi dibatalkan.';
 END IF;
 RAISE NOTICE 'Ruby Nasional Non Venue terbit: 9 kelompok, 59 butir, 6 pilihan pax.';
END $seed$;
COMMIT;

-- Verify the complete saved data after the transaction.
SELECT p.id,p.name,c.name AS category,s.name AS subcategory,p.status,
 (SELECT count(*) FROM organizer.package_sections d WHERE d.package_id=p.id AND d.status='published') AS kelompok_rincian,
 (SELECT coalesce(sum(jsonb_array_length(d.benefits)),0) FROM organizer.package_sections d WHERE d.package_id=p.id AND d.status='published') AS jumlah_benefit,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.status='published') AS pilihan_harga
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
LEFT JOIN organizer.package_subcategories s ON s.id=p.subcategory_id
WHERE p.id='eaf0b211-7c64-57b8-85a2-db545fb478fb' OR lower(btrim(p.name))='ruby non venue';
