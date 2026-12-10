-- Run after 202612100002_vendor_portfolio.sql.
-- Public reference catalog only: does not assign vendors to every package or invent portfolio ownership.
-- Photos can be uploaded in Admin > Galeri Vendor.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE x jsonb; n integer:=0;
BEGIN
 FOR x IN SELECT value FROM jsonb_array_elements($vendors$[
  {
    "id": "c719ad1b-ca63-5f81-ac90-79bda2271c78",
    "name": "Tim Livina — @bysanty_ / @fanny_nazeera_mua",
    "category": "MUA",
    "price": 0,
    "is_included": true,
    "notes": "Hanya untuk calon pengantin wanita (CPW). Tim Livina: @bysanty_ dan @fanny_nazeera_mua.",
    "instagram": "@bysanty_"
  },
  {
    "id": "2d564753-5ca0-58ac-9262-3888c2ae40b8",
    "name": "@ostivani.mua",
    "category": "MUA",
    "price": 750000,
    "is_included": false,
    "notes": "Hanya untuk calon pengantin wanita (CPW).",
    "instagram": "@ostivani.mua"
  },
  {
    "id": "ae66883f-7bc5-5e3c-b77a-a6f17355c103",
    "name": "@mutiagiofani",
    "category": "MUA",
    "price": 1000000,
    "is_included": false,
    "notes": "Hanya untuk calon pengantin wanita (CPW).",
    "instagram": "@mutiagiofani"
  },
  {
    "id": "0de8ffc8-1392-5730-9718-1efa31478980",
    "name": "@zadar_makeup",
    "category": "MUA",
    "price": 1500000,
    "is_included": false,
    "notes": "Hanya untuk calon pengantin wanita (CPW).",
    "instagram": "@zadar_makeup"
  },
  {
    "id": "68aaf083-d606-545b-8635-a6c3b07ee13d",
    "name": "@bydindadws",
    "category": "MUA",
    "price": 1500000,
    "is_included": false,
    "notes": "Hanya untuk calon pengantin wanita (CPW).",
    "instagram": "@bydindadws"
  },
  {
    "id": "df667c33-f621-55ad-bb09-05fc6935ed27",
    "name": "@shalis.makeup",
    "category": "MUA",
    "price": 1500000,
    "is_included": false,
    "notes": "Hanya untuk calon pengantin wanita (CPW).",
    "instagram": "@shalis.makeup"
  },
  {
    "id": "8126b44c-9e54-5683-b348-6826ece1f72d",
    "name": "@makeupbymemey",
    "category": "MUA",
    "price": 1750000,
    "is_included": false,
    "notes": "Hanya untuk calon pengantin wanita (CPW).",
    "instagram": "@makeupbymemey"
  },
  {
    "id": "af07bf54-9ab8-544b-b06d-a69497bebc94",
    "name": "@nadkimakeup",
    "category": "MUA",
    "price": 2000000,
    "is_included": false,
    "notes": "Hanya untuk calon pengantin wanita (CPW).",
    "instagram": "@nadkimakeup"
  },
  {
    "id": "65a90387-9613-52d4-a95a-7cf6540f8f14",
    "name": "@veronashaq",
    "category": "MUA",
    "price": 2500000,
    "is_included": false,
    "notes": "Hanya untuk calon pengantin wanita (CPW).",
    "instagram": "@veronashaq"
  },
  {
    "id": "de04fad8-cf76-57ed-807e-7ba9ce174bdc",
    "name": "@zilkamualizar",
    "category": "MUA",
    "price": 4000000,
    "is_included": false,
    "notes": "Hanya untuk calon pengantin wanita (CPW).",
    "instagram": "@zilkamualizar"
  },
  {
    "id": "8bd6dfe9-c0b6-50d3-9cea-d22cad97b97f",
    "name": "@prscillas",
    "category": "MUA",
    "price": 5000000,
    "is_included": false,
    "notes": "Hanya untuk calon pengantin wanita (CPW).",
    "instagram": "@prscillas"
  },
  {
    "id": "946a830f-dcbd-5c3e-8100-52dbd6f3ad9d",
    "name": "@zubet_weddinggallery",
    "category": "Attire",
    "price": 0,
    "is_included": true,
    "notes": "Di luar upgrade kategori khusus & aksesori adat.",
    "instagram": "@zubet_weddinggallery"
  },
  {
    "id": "513674c7-c45c-5105-82bf-bc955e1b2a22",
    "name": "@Munifahattire",
    "category": "Attire",
    "price": 0,
    "is_included": true,
    "notes": "Di luar upgrade kategori khusus & aksesori adat.",
    "instagram": "@Munifahattire"
  },
  {
    "id": "18cab1b1-a83b-574a-8010-71bebc803425",
    "name": "@miccabrides",
    "category": "Attire",
    "price": 0,
    "is_included": true,
    "notes": "Di luar upgrade kategori khusus & aksesori adat.",
    "instagram": "@miccabrides"
  },
  {
    "id": "93391de2-b7c4-5088-b1a0-0f0ea6f945ff",
    "name": "@sanggarvioletta",
    "category": "Attire",
    "price": 0,
    "is_included": true,
    "notes": "Di luar upgrade kategori khusus & aksesori adat.",
    "instagram": "@sanggarvioletta"
  },
  {
    "id": "9d8acb1f-e7fe-5639-ab57-0f65895485bf",
    "name": "@vessavena",
    "category": "Attire",
    "price": 0,
    "is_included": true,
    "notes": "Di luar upgrade kategori khusus & aksesori adat.",
    "instagram": "@vessavena"
  },
  {
    "id": "66fd3bf0-8101-587e-a043-b6f197378e6d",
    "name": "@sadira.picture",
    "category": "Dokumentasi",
    "price": 0,
    "is_included": true,
    "notes": "",
    "instagram": "@sadira.picture"
  },
  {
    "id": "3ac38e8f-fee4-5a82-82fc-3418b71c9087",
    "name": "@as_picture.co",
    "category": "Dokumentasi",
    "price": 1000000,
    "is_included": false,
    "notes": "",
    "instagram": "@as_picture.co"
  },
  {
    "id": "5609c686-bd27-5fec-9d39-c35402ada14a",
    "name": "@kano.pictures",
    "category": "Dokumentasi",
    "price": 2500000,
    "is_included": false,
    "notes": "",
    "instagram": "@kano.pictures"
  },
  {
    "id": "c9451593-7722-56f9-ba64-d73a4af9de7a",
    "name": "@clinovic_photography",
    "category": "Dokumentasi",
    "price": 3500000,
    "is_included": false,
    "notes": "",
    "instagram": "@clinovic_photography"
  },
  {
    "id": "28358a18-2f63-566d-8cf5-1227ffa9966b",
    "name": "@kanagrafi",
    "category": "Dokumentasi",
    "price": 3500000,
    "is_included": false,
    "notes": "",
    "instagram": "@kanagrafi"
  },
  {
    "id": "ee51a840-89e6-5755-abd1-789107bd095b",
    "name": "@osamupictures",
    "category": "Dokumentasi",
    "price": 4000000,
    "is_included": false,
    "notes": "",
    "instagram": "@osamupictures"
  }
]$vendors$::jsonb) LOOP
 INSERT INTO organizer.vendors(id,name,vendor_category,instagram,description,is_active,is_default,upgrade_price,sort_order)
 VALUES((x->>'id')::uuid,x->>'name',x->>'category',x->>'instagram',x->>'notes',true,
 (x->>'is_included')::boolean,(x->>'price')::bigint,n)
 ON CONFLICT(id) DO UPDATE SET name=EXCLUDED.name,vendor_category=EXCLUDED.vendor_category,
 instagram=EXCLUDED.instagram,description=EXCLUDED.description,is_active=true,
 is_default=EXCLUDED.is_default,upgrade_price=EXCLUDED.upgrade_price;
 n:=n+1;
 END LOOP;
END $seed$;
COMMIT;
SELECT name,vendor_category,is_default,upgrade_price,is_active FROM organizer.vendors WHERE is_active ORDER BY sort_order,id;
