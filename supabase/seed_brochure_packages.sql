-- Run in Supabase SQL Editor after 202611090001_package_service_media.sql.
-- Draft content only. Existing rows and media are preserved.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026, 5);

DO $seed$
DECLARE
  adat_id uuid;
  batak_id uuid;
  service_key uuid;
  next_order integer;
BEGIN
  INSERT INTO organizer.package_categories(name, has_subcategories, sort_order)
  VALUES ('Adat', true, 0)
  ON CONFLICT DO NOTHING;

  SELECT id INTO adat_id FROM organizer.package_categories
  WHERE lower(btrim(name)) = 'adat' AND has_subcategories;
  IF adat_id IS NULL THEN
    RAISE EXCEPTION 'Kategori Adat harus menggunakan subkategori sebelum seed dijalankan.';
  END IF;

  INSERT INTO organizer.package_subcategories(category_id, name, sort_order)
  VALUES (adat_id, 'Batak', 0)
  ON CONFLICT DO NOTHING;

  SELECT id INTO STRICT batak_id FROM organizer.package_subcategories
  WHERE category_id = adat_id AND lower(btrim(name)) = 'batak';

  INSERT INTO organizer.services(id, title, slug, summary, description, sort_order, status)
  VALUES (
    '20261109-0001-4000-8000-000000000001',
    'Crew On The Day Batak (Hari H)',
    'crew-on-the-day-batak',
    'Tim wedding organizer untuk koordinasi vendor dan pendampingan pernikahan adat Batak.',
    'Koordinasi dimulai sejak H-30 dan dilanjutkan dengan final technical meeting di venue. Pada hari acara, tim Livina mendampingi keluarga dan mengoordinasikan vendor.',
    (SELECT coalesce(max(sort_order), -1) + 1 FROM organizer.services),
    'draft'
  )
  ON CONFLICT DO NOTHING;

  SELECT id INTO STRICT service_key FROM organizer.services
  WHERE slug = 'crew-on-the-day-batak' OR id = '20261109-0001-4000-8000-000000000001'
  ORDER BY (slug = 'crew-on-the-day-batak') DESC LIMIT 1;

  SELECT coalesce(max(sort_order), -1) + 1 INTO next_order FROM organizer.packages;

  INSERT INTO organizer.packages (
    id, name, category_id, subcategory_id, package_kind, price, price_from,
    benefits, service_id, sort_order, status
  )
  SELECT offer.id::uuid, offer.name, adat_id, batak_id, offer.kind, offer.price, offer.price_from,
    to_jsonb(offer.benefits), CASE WHEN offer.link_service THEN service_key END,
    next_order + offer.position, 'draft'
  FROM (VALUES
    ('20261109-0002-4000-8000-000000000001', 'WO Full Day – Crew On The Day Batak', 'non_venue', 8500000, false,
      ARRAY[
        'Grup koordinasi semua vendor mulai H-30',
        'Satu kali final technical meeting di venue bersama vendor dan keluarga',
        'Konsultasi tanpa batas melalui grup',
        'Wedding booklet',
        'HT untuk seluruh crew',
        'Dokumentasi serah terima saat acara'
      ], true, 0),
    ('20261109-0002-4000-8000-000000000002', 'Pemberkatan Only', 'non_venue', 3500000, false,
      ARRAY['3 crew profesional', 'Technical meeting offline',
        'Penyusunan rundown dan konsep', 'Pembersihan dan tindak lanjut setelah acara'], false, 1),
    ('20261109-0002-4000-8000-000000000003', 'Holy Matrimony / Akad', 'non_venue', 5000000, false,
      ARRAY['Penyusunan rundown dan konsep', 'Satu kali meeting offline',
        'Satu kali final meeting offline bersama semua vendor', 'Technical meeting hingga 12 jam',
        'Pembersihan dan tindak lanjut setelah acara', '3 crew profesional'], false, 2),
    ('20261109-0002-4000-8000-000000000004', 'Wedding Planner', 'non_venue', 17000000, true,
      ARRAY['Penyusunan rundown dan konsep', 'Satu kali meeting offline',
        'Satu kali final meeting offline bersama semua vendor', 'Technical meeting hingga 12 jam',
        'Pembersihan dan tindak lanjut setelah acara', 'Special planner dan 6 crew profesional',
        'Tambahan crew Rp650.000 per orang', 'Dua sampai tiga pertemuan konsep, tema, dan moodboard',
        'Pendampingan food tasting, final fitting, sesi prewedding, kunjungan venue, dan gladi bersih',
        'Kurasi dan koordinasi vendor', 'Timeline dan checklist persiapan',
        'Koordinasi pengalaman tamu dan jalannya acara'], false, 3),
    ('20261109-0002-4000-8000-000000000005', 'All Package', 'all_in', 420000000, true,
      ARRAY['Cakupan layanan Wedding Planner', 'Penyusunan rundown dan konsep', 'Satu kali meeting online',
        'Satu kali final meeting offline bersama semua vendor', 'Technical meeting hingga 6 jam',
        'Pembersihan dan tindak lanjut setelah acara', 'Pilihan venue, dekorasi, katering Batak atau nasional, fotografer, dan musik'], false, 4)
  ) AS offer(id, name, kind, price, price_from, benefits, link_service, position)
  WHERE NOT EXISTS (
    SELECT 1 FROM organizer.packages p
    WHERE p.category_id = adat_id AND p.subcategory_id = batak_id
      AND lower(btrim(p.name)) = lower(btrim(offer.name))
  )
  ON CONFLICT (id) DO NOTHING;
END
$seed$;

COMMIT;
