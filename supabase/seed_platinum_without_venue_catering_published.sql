-- Apply after 202612100001_package_without_catering.sql.
-- Nasional / Non Venue / no catering. Fixed price, no pax variants.
-- Independent Platinum package ID; does not change other packages.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE cat uuid; pkg uuid := 'ceedc0c6-41bb-59bb-b5c6-2720b3ce43fd'; x jsonb; n integer:=0;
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
 IF EXISTS(SELECT 1 FROM organizer.package_variants WHERE package_id=pkg) THEN RAISE EXCEPTION 'Paket Platinum harus tanpa pilihan pax. Periksa variasi yang sudah ada.'; END IF;
 INSERT INTO organizer.packages(id,name,category_id,package_kind,price,price_from,catering_source,benefits,status,sort_order)
 VALUES(pkg,'Platinum',cat,'non_venue',68850000,false,'none',
 '["Makeup & Busana","Dekorasi","Wedding Organizer","Dokumentasi","Bonus","Ketentuan Paket"]'::jsonb,'published',
 (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages))
 ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,category_id=EXCLUDED.category_id,
 subcategory_id=NULL,price=68850000,price_from=false,
 package_kind='non_venue',catering_source='none',benefits=EXCLUDED.benefits,status='published';
 FOR x IN SELECT value FROM jsonb_array_elements($data$[
  {
    "id": "b44e5d4a-5750-5595-b594-13c43e0b4e84",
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
    "id": "589be9fb-67f9-5ba2-b6b6-e25c73bcce1e",
    "name": "Dekorasi",
    "benefits": [
      "Backdrop pelaminan maks 10 meter mix flower",
      "1 set sofa pengantin",
      "Minigarden",
      "Setting akad",
      "Standing flower di pelaminan",
      "Hiasan jalan pengantin",
      "Gazebo kaki 4",
      "Backdrop penerima tamu",
      "Backdrop Entertainment",
      "Backdrop Photogallery",
      "Pergola/gate",
      "Karpet / melaminto",
      "Lighting"
    ]
  },
  {
    "id": "49335e5e-4127-547e-b366-2de2c5bb2668",
    "name": "Wedding Organizer",
    "benefits": [
      "Waktu kerja mulai H-30 sampai hari H",
      "1 WO coordinator on the day",
      "7-9 WO crew on the day",
      "Membuat grup koordinasi wedding",
      "Menyusun rundown",
      "Koordinasi all vendor & keluarga",
      "1x technical meeting",
      "Mengatur & mengawasi jalannya acara"
    ]
  },
  {
    "id": "c07c81fe-74d1-5be3-82c3-536a6fb76463",
    "name": "Dokumentasi",
    "benefits": [
      "Unlimited shoot",
      "All file editing",
      "Video cinematic",
      "Album kolase"
    ]
  },
  {
    "id": "661db6f1-901b-53dd-902d-4c56c595da5b",
    "name": "Bonus",
    "benefits": [
      "Entertainment (mini akustik)",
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
    "id": "19354a12-988b-518e-825b-c1e08ab05155",
    "name": "Ketentuan Paket",
    "benefits": [
      "Venue dan catering tidak termasuk.",
      "Harga tetap Rp68.850.000; tidak menggunakan pilihan pax."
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
WHERE p.id='ceedc0c6-41bb-59bb-b5c6-2720b3ce43fd';
