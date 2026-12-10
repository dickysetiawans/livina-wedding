-- Apply after 202612100001_package_without_catering.sql.
-- Nasional / Non Venue / no catering. Fixed price, no pax variants.
-- Independent Premium package ID; does not change other packages.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE cat uuid; pkg uuid := '512b6d54-992e-5ae1-aa16-58f8bc76b201'; x jsonb; n integer:=0;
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
 IF EXISTS(SELECT 1 FROM organizer.package_variants WHERE package_id=pkg) THEN RAISE EXCEPTION 'Paket Premium harus tanpa pilihan pax. Periksa variasi yang sudah ada.'; END IF;
 INSERT INTO organizer.packages(id,name,category_id,package_kind,price,price_from,catering_source,benefits,status,sort_order)
 VALUES(pkg,'Premium',cat,'non_venue',89850000,false,'none',
 '["Makeup & Busana","Dekorasi — All Fresh Flower","Wedding Organizer","Dokumentasi","Bonus","Ketentuan Paket"]'::jsonb,'published',
 (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages))
 ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,category_id=EXCLUDED.category_id,
 subcategory_id=NULL,price=89850000,price_from=false,
 package_kind='non_venue',catering_source='none',benefits=EXCLUDED.benefits,status='published';
 FOR x IN SELECT value FROM jsonb_array_elements($data$[
  {
    "id": "5fc14047-369e-5c82-b2e5-1705bcf47241",
    "name": "Makeup & Busana",
    "benefits": [
      "MUA by: Memey / Dewi Laksmi / Verona",
      "Attire: Munifah",
      "Makeup akad CPW",
      "1 pasang busana akad",
      "Retouch Resepsi",
      "1 pasang busana resepsi",
      "Rias & busana ibu 2 orang",
      "Busana bapak 2 orang",
      "Rias & busana penerima tamu 4 orang",
      "Rias & busana among 4 pasang"
    ]
  },
  {
    "id": "94c40a5e-0150-5487-a3da-b44f25bc98e2",
    "name": "Dekorasi — All Fresh Flower",
    "benefits": [
      "Backdrop pelaminan maks 15 meter fresh flower",
      "1 set sofa pengantin",
      "Minigarden",
      "Setting akad",
      "Standing flower di pelaminan",
      "Hiasan jalan pengantin",
      "Gazebo kaki 4 + lantai akrilik",
      "Pohon mapple 2 pcs",
      "Backdrop penerima tamu",
      "Backdrop Entertainment",
      "Backdrop Photogallery",
      "Pergola/gate",
      "Karpet / melamin",
      "Lighting"
    ]
  },
  {
    "id": "e28b2d05-eefd-5192-9d51-300f159f02b3",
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
    "id": "93198937-4ec3-5ff0-adaa-edd815dcbb41",
    "name": "Dokumentasi",
    "benefits": [
      "Unlimited shoot",
      "All file editing",
      "Video cinematic",
      "Album kolase"
    ]
  },
  {
    "id": "c37203f1-d86d-53c0-93cd-dd31d8aea10d",
    "name": "Bonus",
    "benefits": [
      "Entertainment (mini akustik)",
      "Dry Ice",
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
    "id": "ba186515-05ee-57d8-be45-68be40530c32",
    "name": "Ketentuan Paket",
    "benefits": [
      "Venue dan catering tidak termasuk.",
      "Harga tetap Rp89.850.000; tidak menggunakan pilihan pax."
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
WHERE p.id='512b6d54-992e-5ae1-aa16-58f8bc76b201';
