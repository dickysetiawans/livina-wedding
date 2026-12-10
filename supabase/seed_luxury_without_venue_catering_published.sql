-- Apply after 202612100001_package_without_catering.sql.
-- Nasional / Non Venue / no catering. Fixed price, no pax variants.
-- Independent Luxury package ID; does not change other packages.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE cat uuid; pkg uuid := '059d87a1-414b-5ba8-a300-c919ccdd8d0b'; x jsonb; n integer:=0;
BEGIN
 INSERT INTO organizer.package_categories(name,has_subcategories,sort_order)
 VALUES('Nasional',false,(SELECT coalesce(max(sort_order),-1)+1 FROM organizer.package_categories))
 ON CONFLICT DO NOTHING;
 SELECT id INTO cat FROM organizer.package_categories WHERE lower(btrim(name))='nasional' AND NOT has_subcategories;
 IF cat IS NULL THEN RAISE EXCEPTION 'Kategori Nasional tanpa subkategori belum ditemukan. Periksa pengaturan kategori.'; END IF;
 IF EXISTS(SELECT 1 FROM organizer.packages p
   JOIN organizer.package_categories c ON c.id=p.category_id
   WHERE p.id=pkg AND lower(btrim(c.name)) <> 'nasional') THEN
   RAISE EXCEPTION 'ID paket dipakai kategori lain; transaksi dibatalkan.';
 END IF;
 IF EXISTS(SELECT 1 FROM organizer.package_variants WHERE package_id=pkg) THEN RAISE EXCEPTION 'Paket Luxury harus tanpa pilihan pax. Periksa variasi yang sudah ada.'; END IF;
 INSERT INTO organizer.packages(id,name,category_id,package_kind,price,price_from,catering_source,benefits,status,sort_order)
 VALUES(pkg,'Luxury',cat,'non_venue',49850000,false,'none',
 '["Makeup & Busana","Dekorasi","Wedding Organizer","Dokumentasi","Bonus","Ketentuan Paket"]'::jsonb,'published',
 (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages))
 ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,category_id=EXCLUDED.category_id,
 subcategory_id=NULL,price=49850000,price_from=false,
 package_kind='non_venue',catering_source='none',benefits=EXCLUDED.benefits,status='published';
 FOR x IN SELECT value FROM jsonb_array_elements($data$[
  {
    "id": "bf946f72-9e54-583f-bf9f-120b56f4818b",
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
    "id": "07384847-b9d8-5a99-9ccb-cde97ad74ee3",
    "name": "Dekorasi",
    "benefits": [
      "Backdrop pelaminan maks 8 meter mix flower",
      "1 set sofa pengantin",
      "Minigarden",
      "Setting akad",
      "Standing flower di pelaminan",
      "Hiasan jalan pengantin",
      "Backdrop penerima tamu",
      "Backdrop Entertainment",
      "Backdrop Photogallery",
      "Pergola / gate / gazebo",
      "Karpet",
      "Lighting"
    ]
  },
  {
    "id": "76ecd0c4-8655-50d3-bf2b-05f1550aa20f",
    "name": "Wedding Organizer",
    "benefits": [
      "Waktu kerja mulai H-30 sampai hari H",
      "1 WO coordinator on the day",
      "6-8 WO crew on the day (maks 1000 pax)",
      "Membuat grup koordinasi wedding",
      "Menyusun rundown",
      "Koordinasi all vendor & keluarga",
      "1x technical meeting",
      "Mengatur & mengawasi jalannya acara"
    ]
  },
  {
    "id": "b55f2bd4-1d6c-54f0-a760-121d80a5c7a1",
    "name": "Dokumentasi",
    "benefits": [
      "Unlimited shoot",
      "All file editing",
      "Video cinematic",
      "Album kolase"
    ]
  },
  {
    "id": "e5cce51a-b134-5888-8d56-1aa28cbccd9a",
    "name": "Bonus",
    "benefits": [
      "Entertainment (mini acoustic band)",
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
    "id": "9f2a4b35-0d18-546b-ba12-3b16a695ce2b",
    "name": "Ketentuan Paket",
    "benefits": [
      "Venue dan catering tidak termasuk.",
      "Harga tetap Rp49.850.000; tidak menggunakan pilihan pax."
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
WHERE p.id='059d87a1-414b-5ba8-a300-c919ccdd8d0b';
