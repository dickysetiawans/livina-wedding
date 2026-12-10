-- Apply after 202612100001_package_without_catering.sql.
-- Nasional / Non Venue / no catering. Fixed price, no pax variants.
-- Reuses the prior Intimate seed ID and corrects its category without duplicating the package.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE cat uuid; pkg uuid := 'af246677-c719-57db-a47d-41735d1b2388'; x jsonb; n integer:=0;
BEGIN
 INSERT INTO organizer.package_categories(name,has_subcategories,sort_order)
 VALUES('Nasional',false,(SELECT coalesce(max(sort_order),-1)+1 FROM organizer.package_categories))
 ON CONFLICT DO NOTHING;
 SELECT id INTO cat FROM organizer.package_categories WHERE lower(btrim(name))='nasional' AND NOT has_subcategories;
 IF cat IS NULL THEN RAISE EXCEPTION 'Kategori Nasional tanpa subkategori belum ditemukan. Periksa pengaturan kategori.'; END IF;
 IF EXISTS(SELECT 1 FROM organizer.packages p
   JOIN organizer.package_categories c ON c.id=p.category_id
   WHERE p.id=pkg AND lower(btrim(c.name)) NOT IN ('nasional','intimate')) THEN
   RAISE EXCEPTION 'ID paket dipakai kategori lain; transaksi dibatalkan.';
 END IF;
 IF EXISTS(SELECT 1 FROM organizer.package_variants WHERE package_id=pkg) THEN RAISE EXCEPTION 'Paket Intimate harus tanpa pilihan pax. Periksa variasi yang sudah ada.'; END IF;
 INSERT INTO organizer.packages(id,name,category_id,package_kind,price,price_from,catering_source,benefits,status,sort_order)
 VALUES(pkg,'Intimate',cat,'non_venue',39750000,false,'none',
 '["Makeup & Busana","Dekorasi","Wedding Organizer","Dokumentasi","Bonus","Ketentuan Paket"]'::jsonb,'published',
 (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages))
 ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,category_id=EXCLUDED.category_id,
 subcategory_id=NULL,price=39750000,price_from=false,
 package_kind='non_venue',catering_source='none',benefits=EXCLUDED.benefits,status='published';
 FOR x IN SELECT value FROM jsonb_array_elements($data$[
  {
    "id": "1f2ed667-47d7-504b-abd6-cd9a2913e156",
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
    "id": "1b1ce198-0197-5726-b659-f85cc6c71725",
    "name": "Dekorasi",
    "benefits": [
      "Backdrop pelaminan maks 6 meter mix flower",
      "1 set sofa pengantin",
      "Minigarden",
      "Setting akad",
      "Standing flower di pelaminan",
      "Hiasan jalan pengantin",
      "Pergola/gate",
      "Karpet",
      "Lighting"
    ]
  },
  {
    "id": "59b8ae4c-33b1-5eb9-80db-0376471c53e9",
    "name": "Wedding Organizer",
    "benefits": [
      "Waktu kerja mulai H-30 sampai hari H",
      "1 WO coordinator on the day",
      "4-6 WO crew on the day (maks 500 pax)",
      "Membuat grup koordinasi wedding",
      "Menyusun rundown",
      "Koordinasi all vendor & keluarga",
      "1x technical meeting",
      "Mengatur & mengawasi jalannya acara"
    ]
  },
  {
    "id": "b696361f-5360-548f-af7d-af893475f8ed",
    "name": "Dokumentasi",
    "benefits": [
      "Unlimited shoot",
      "All file editing",
      "Video cinematic sosmed",
      "Album kolase"
    ]
  },
  {
    "id": "fa42411a-2a17-5cd3-b9a5-8491e9ab4713",
    "name": "Bonus",
    "benefits": [
      "Entertainment (singer + keyboard)",
      "MC",
      "Hias seserahan",
      "Henna",
      "Gate Rustic",
      "Wedding Sign",
      "Kotak angpao",
      "Kotak cincin",
      "Handbouquet",
      "Softlens"
    ]
  },
  {
    "id": "d0cbb124-8f36-52da-b11f-be1366799f58",
    "name": "Ketentuan Paket",
    "benefits": [
      "Venue dan catering tidak termasuk.",
      "Harga tetap Rp39.750.000; tidak menggunakan pilihan pax."
    ]
  }
]$data$::jsonb) LOOP
 IF EXISTS(SELECT 1 FROM organizer.package_sections WHERE id=(x->>'id')::uuid AND package_id<>pkg) THEN
 RAISE EXCEPTION 'ID rincian dipakai paket lain.'; END IF;
 INSERT INTO organizer.package_sections(id,package_id,name,benefits,sort_order,status)
 VALUES((x->>'id')::uuid,pkg,x->>'name',x->'benefits',n,'published')
 ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,benefits=EXCLUDED.benefits,sort_order=EXCLUDED.sort_order,status='published';
 n:=n+1;
 END LOOP;
 UPDATE organizer.package_categories SET is_active=true WHERE id=cat;
END $seed$;
COMMIT;
SELECT p.id,p.name,c.name AS kategori,p.package_kind,p.price,p.price_from,p.catering_source,p.status,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id) AS pilihan_pax,
 (SELECT count(*) FROM organizer.package_sections d WHERE d.package_id=p.id AND d.status='published') AS kelompok_rincian
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
WHERE p.id='af246677-c719-57db-a47d-41735d1b2388';
