-- Standalone Nasional All In Diamond Gedung Premium: all 11 source venue offers, published.
-- All 11 venue offers use 300 pax, following the latest user correction.
-- Requires migration 202612070001_package_catering_source.sql.
-- Independent package/section/variant IDs. Does not modify Diamond Non Venue or other packages.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE
 data jsonb := $data${
  "id": "22c54e8c-3680-558e-a528-f4cdb1bf2f9b",
  "name": "All In Diamond Gedung Premium",
  "sections": [
    {
      "id": "28f9b56c-b9c2-5f28-b630-3f16a8b5ad41",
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
      "id": "40395ca1-b2f4-5c0b-acee-6faabfd61a08",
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
      "id": "fcb01ba6-6c45-5872-830a-897205351270",
      "name": "Dokumentasi",
      "benefits": [
        "Unlimited shoot",
        "All file editing",
        "Video cinematic sosmed",
        "Album kolase"
      ]
    },
    {
      "id": "00054336-c458-5f39-8dfd-00665c7c274a",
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
      "id": "a22362c4-ea8c-5cfa-af81-01e8138ea7b6",
      "name": "Venue & Catering",
      "benefits": [
        "Sewa venue sudah termasuk dalam harga paket.",
        "Catering disediakan oleh venue yang dipilih.",
        "Menu catering mengikuti venue yang dipilih, bukan menu Catering Diamond Non Venue.",
        "Harga setiap pilihan venue adalah total harga paket All In, tidak ditambahkan dengan harga Diamond Non Venue.",
        "Seluruh pilihan venue dalam paket ini untuk 300 pax."
      ]
    },
    {
      "id": "c56f0894-1363-556e-a396-b8d11cdb057c",
      "name": "Catatan Paket All In",
      "benefits": [
        "BERSIH: tidak ada biaya lain-lain.",
        "Jam kerja vendor 6 jam (5 jam acara + 1 jam clear up)."
      ]
    }
  ],
  "variants": [
    {
      "name": "Beacukai (Merauke)",
      "price": 175000000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "Beacukai (Merauke)",
      "id": "c05ed461-161c-574e-a0cc-c608b213f772"
    },
    {
      "name": "K-Link Tower",
      "price": 225000000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "K-Link Tower",
      "id": "ff2b2d17-285b-5012-b974-71467f24fdc8"
    },
    {
      "name": "Hotel Ambhara (Grand Ballroom)",
      "price": 183000000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "Hotel Ambhara (Grand Ballroom)",
      "id": "10e9df79-c1ef-5418-a6ed-dc9520dc1950"
    },
    {
      "name": "Nyi Ageng Serang",
      "price": 135000000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "Nyi Ageng Serang",
      "id": "84390a56-fa1e-5863-b960-02d6a95299e6"
    },
    {
      "name": "Gd Lemigas",
      "price": 133500000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "Gd Lemigas",
      "id": "6ae0a9c1-a8ed-5256-9ef4-64101b4349e6"
    },
    {
      "name": "Nuwansa BRIN",
      "price": 189000000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "Nuwansa BRIN",
      "id": "ba8bc50f-c40c-5613-88b6-e84c61141032"
    },
    {
      "name": "Sasana Modern",
      "price": 139500000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "Sasana Modern",
      "id": "092831a0-f3f5-5a9d-90bd-d44e933a004a"
    },
    {
      "name": "Calathea Lutea",
      "price": 141000000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "Calathea Lutea",
      "id": "30896414-eec1-54f0-83fa-4a4c04aecbde"
    },
    {
      "name": "Aula Buya Hamka",
      "price": 142000000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "Aula Buya Hamka",
      "id": "368c3a3f-d812-5427-bf0f-24c2be411636"
    },
    {
      "name": "Auditorium Deptan",
      "price": 220000000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "Auditorium Deptan",
      "id": "019be606-0dd4-5e15-b038-4834bba27ac7"
    },
    {
      "name": "Graha Marinir",
      "price": 135000000,
      "pax": 300,
      "region": "Gedung Premium",
      "notes": "Harga total All In termasuk venue dan catering dari venue. 300 pax.",
      "venue": "Graha Marinir",
      "id": "e06b1655-d482-548a-9d4f-12c965268d5f"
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
 IF EXISTS(SELECT 1 FROM organizer.packages WHERE id=(data->>'id')::uuid AND category_id<>cat) THEN
   RAISE EXCEPTION 'ID paket tersendiri berada pada kategori lain.';
 END IF;
 pkg:=(data->>'id')::uuid;
 pkg:=coalesce(pkg,(data->>'id')::uuid);
 INSERT INTO organizer.packages(id,name,category_id,subcategory_id,package_kind,price,price_from,catering_source,benefits,sort_order,status)
 VALUES(pkg,data->>'name',cat,child,'all_in',133500000,true,'venue',
 (SELECT jsonb_agg(z->>'name') FROM jsonb_array_elements(data->'sections') z),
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
   x->>'notes',n,'published')
  ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,pax=EXCLUDED.pax,venue_id=EXCLUDED.venue_id,
   price=EXCLUDED.price,notes=EXCLUDED.notes,sort_order=EXCLUDED.sort_order,status='published';
  n:=n+1;
 END LOOP;
 UPDATE organizer.package_categories SET is_active=true WHERE id=cat;

 IF n<>11 THEN RAISE EXCEPTION 'Pilihan venue tidak lengkap.'; END IF;
END $seed$;
COMMIT;
SELECT p.name,c.name AS kategori,s.name AS subkategori,p.status,p.catering_source,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.status='published') AS pilihan_venue
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
LEFT JOIN organizer.package_subcategories s ON s.id=p.subcategory_id
WHERE p.id='22c54e8c-3680-558e-a528-f4cdb1bf2f9b';
