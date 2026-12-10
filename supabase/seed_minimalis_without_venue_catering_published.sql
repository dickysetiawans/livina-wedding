-- Apply after 202612100001_package_without_catering.sql. Fixed price, no pax variants.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE cat uuid; pkg uuid := 'a8c9341b-8804-59ca-819e-788e2baafccf'; x jsonb; n integer:=0;
BEGIN
 SELECT id INTO cat FROM organizer.package_categories WHERE lower(btrim(name))='nasional' AND NOT has_subcategories;
 IF cat IS NULL THEN RAISE EXCEPTION 'Kategori Nasional tanpa subkategori belum ditemukan.'; END IF;
 IF EXISTS(SELECT 1 FROM organizer.packages WHERE id=pkg AND category_id<>cat) THEN RAISE EXCEPTION 'ID paket dipakai kategori lain.'; END IF;
 IF EXISTS(SELECT 1 FROM organizer.package_variants WHERE package_id=pkg) THEN RAISE EXCEPTION 'Paket Minimalis harus tanpa pilihan pax. Periksa variasi yang sudah ada.'; END IF;
 INSERT INTO organizer.packages(id,name,category_id,package_kind,price,price_from,catering_source,benefits,status,sort_order)
 VALUES(pkg,'Minimalis',cat,'non_venue',27850000,false,'none',
 '["Makeup & Busana","Dekorasi","Wedding Organizer","Dokumentasi","Bonus","Ketentuan Paket"]'::jsonb,'published',
 (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages))
 ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,price=27850000,price_from=false,
 package_kind='non_venue',catering_source='none',benefits=EXCLUDED.benefits,status='published';
 FOR x IN SELECT value FROM jsonb_array_elements($data$[
  {
    "id": "f5522bb9-cdf4-595b-8461-117662fb96ee",
    "name": "Makeup & Busana",
    "benefits": [
      "Makeup akad CPW",
      "1 pasang busana akad atau resepsi",
      "Rias & busana ibu 2 orang",
      "Busana bapak 2 orang",
      "Rias & busana penerima tamu 2 orang"
    ]
  },
  {
    "id": "551c4144-40e3-5534-a79f-2196709a873b",
    "name": "Dekorasi",
    "benefits": [
      "Backdrop pelaminan maks 5 meter artificial premium",
      "Setting akad ATAU sofa pelaminan",
      "Standing flower di pelaminan",
      "Hiasan jalan pengantin",
      "Karpet",
      "Lighting"
    ]
  },
  {
    "id": "665981f8-966a-53d2-a534-bdd0955e128a",
    "name": "Wedding Organizer",
    "benefits": [
      "Waktu kerja mulai H-30 sampai hari H",
      "1 WO coordinator on the day",
      "3 WO crew on the day (maks 300 pax)",
      "Membuat grup koordinasi wedding",
      "Menyusun rundown",
      "Koordinasi all vendor & keluarga",
      "1x technical meeting",
      "Mengatur & mengawasi jalannya acara"
    ]
  },
  {
    "id": "f27d759c-16fb-50a5-bfa5-b00bc467423f",
    "name": "Dokumentasi",
    "benefits": [
      "Unlimited shoot",
      "All file editing",
      "Video cinematic",
      "Album kolase"
    ]
  },
  {
    "id": "0955d1da-bd4d-5fdd-8524-8f7601a09b12",
    "name": "Bonus",
    "benefits": [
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
    "id": "c461e56e-bdfe-5551-9e54-da3a3d10d813",
    "name": "Ketentuan Paket",
    "benefits": [
      "Venue dan catering tidak termasuk.",
      "Harga tetap Rp27.850.000; tidak menggunakan pilihan pax."
    ]
  }
]$data$::jsonb) LOOP
 INSERT INTO organizer.package_sections(id,package_id,name,benefits,sort_order,status)
 VALUES((x->>'id')::uuid,pkg,x->>'name',x->'benefits',n,'published')
 ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,benefits=EXCLUDED.benefits,sort_order=EXCLUDED.sort_order,status='published';
 n:=n+1;
 END LOOP;
 UPDATE organizer.package_categories SET is_active=true WHERE id=cat;
END $seed$;
COMMIT;
SELECT id,name,price,price_from,catering_source,status FROM organizer.packages WHERE id='a8c9341b-8804-59ca-819e-788e2baafccf';
