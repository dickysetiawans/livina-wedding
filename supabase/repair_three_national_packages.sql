-- Repair the three main Nasional packages and publish their complete base prices/benefits.
-- Run in Supabase SQL Editor after the complete catalog migration.
-- Legacy venue-group packages become drafts with all their rows retained for reconciliation.
-- Published Ruby/Diamond venue offers are total package prices, used directly.
-- Hotel & Resto references stay draft until tier-specific totals are confirmed.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $repair$
DECLARE
 category_name text := 'Nasional';
 subcategory_name text := NULL;
 category_key uuid;
 subcategory_key uuid;
 uses_children boolean;
 target_key uuid;
 venue_key uuid;
 keep_ids uuid[] := ARRAY[]::uuid[];
 p jsonb; s jsonb; v jsonb; n integer;
 catalog jsonb := $catalog$[
  {
    "id": "5eb6b381-598a-5f33-8e62-d6b2cfc91501",
    "name": "Bronze",
    "kind": "non_venue",
    "source": "093054",
    "sections": [
      {
        "id": "9c9d1d8d-003f-5936-bdf1-82599d757645",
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
        "id": "b25103d3-13ad-593f-9373-4ffe4337c914",
        "name": "Dekorasi",
        "benefits": [
          "Backdrop pelaminan maks 6 m",
          "1 set sofa pengantin",
          "minigarden",
          "Setting akad",
          "Standing flower di pelaminan",
          "Hiasan jalan pengantin",
          "pagar VIP",
          "pergola/gate",
          "Karpet",
          "Lighting"
        ]
      },
      {
        "id": "6c74893f-1858-5464-bbe5-936f017db975",
        "name": "Dokumentasi",
        "benefits": [
          "Unlimited shoot",
          "All file editing",
          "Video cinematic sosmed",
          "Album kolase"
        ]
      },
      {
        "id": "1db272df-aedd-596e-b6e7-1a41b4cdcc57",
        "name": "Catering Tipe Bronze",
        "benefits": [
          "Nasi",
          "Soup",
          "Olahan Ayam atau ikan",
          "Sayuran",
          "Menu pendamping",
          "Kerupuk",
          "Aqua"
        ]
      },
      {
        "id": "81b8a84a-ea68-54d9-8b72-00bfa1e5f1dd",
        "name": "Dessert 50%",
        "benefits": [
          "Puding",
          "Buah potong",
          "Softdrink"
        ]
      },
      {
        "id": "4b83318f-5bc0-515c-b409-37f4763e3b13",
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
        "id": "c4c6e4f2-2db6-5b1e-9e0c-e4a63c921cbc",
        "name": "Makanan akad (pilih salah satu)",
        "benefits": [
          "Soto ayam",
          "Lontong sayur"
        ]
      },
      {
        "id": "07f4f97e-6442-59a7-8861-c6d2224ca8c8",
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
      }
    ],
    "variants": [
      {
        "name": "300 pax",
        "pax": 300,
        "price": 59500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "ea91ee11-d168-572a-b735-f0c3f0d4ba20"
      },
      {
        "name": "400 pax",
        "pax": 400,
        "price": 64750000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "c43ea5ff-7e08-5f6a-b519-4d55a39ec2ba"
      },
      {
        "name": "500 pax",
        "pax": 500,
        "price": 69700000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "8e28e5ba-dc58-5c73-945e-e598b771bee4"
      },
      {
        "name": "600 pax",
        "pax": 600,
        "price": 78500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "ae5b8302-eded-5555-9370-f0506d39a062"
      },
      {
        "name": "800 pax",
        "pax": 800,
        "price": 94500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "9dc67064-68d4-5e72-b6ce-39a9b8c8e2f6"
      },
      {
        "name": "1000 pax",
        "pax": 1000,
        "price": 99500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "90c44076-feee-5242-a3d3-066b8a879823"
      }
    ],
    "price": 59500000
  },
  {
    "id": "eaf0b211-7c64-57b8-85a2-db545fb478fb",
    "name": "Ruby",
    "kind": "non_venue",
    "source": "093110",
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
          "backdrop entertainment",
          "backdrop penerima tamu",
          "backdrop photo area",
          "pagar VIP",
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
        "id": "4478f45b-3882-5463-afcf-67af53df5050",
        "name": "Ketentuan Paket dengan Venue",
        "benefits": [
          "BERSIH .. tidak ada biaya lain2",
          "Jam kerja vendor 6 jam ((5 jam acara + 1 jam clear up))"
        ]
      }
    ],
    "variants": [
      {
        "name": "300 pax",
        "pax": 300,
        "price": 68500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "4cbdf6ab-f150-548b-8a86-8f7927f69884"
      },
      {
        "name": "400 pax",
        "pax": 400,
        "price": 77750000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "aa603854-f8c1-5c52-a9dc-bbf6964ccf36"
      },
      {
        "name": "500 pax",
        "pax": 500,
        "price": 84700000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "d5f703f6-036b-5e18-a576-bb42c878d6aa"
      },
      {
        "name": "600 pax",
        "pax": 600,
        "price": 93500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "c3451cdf-b987-5a65-879d-c05e3aa4f501"
      },
      {
        "name": "800 pax",
        "pax": 800,
        "price": 108500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "39936dff-1a57-546a-b3d8-48de94ac1f1a"
      },
      {
        "name": "1000 pax",
        "pax": 1000,
        "price": 119500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "7408e310-38bd-5e3c-84c8-e1dce05d4f0b"
      },
      {
        "name": "GOR jakarta",
        "price": 95500000,
        "pax": 500,
        "region": "Belum dicantumkan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "GOR jakarta",
        "id": "cf72b4f7-fddb-53e5-bbd1-b26354c46590"
      },
      {
        "name": "Aula SMKn 57",
        "price": 95850000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Aula SMKn 57",
        "id": "94620ab6-e738-5fd2-a457-0f0f2c955075"
      },
      {
        "name": "Balai Tetap Setia",
        "price": 129500000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Balai Tetap Setia",
        "id": "3b83e58c-e58e-5850-957a-bcb7ec5e72a5"
      },
      {
        "name": "Masjid Al Huda Tebet",
        "price": 95000000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Masjid Al Huda Tebet",
        "id": "e414a05e-698d-5909-a95d-b2c22c07d399"
      },
      {
        "name": "Sanggar De Batavia",
        "price": 105500000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Sanggar De Batavia",
        "id": "d64f9a68-4604-5226-a105-c401b08bdda6"
      },
      {
        "name": "Kemiri Jagakarsa",
        "price": 97000000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Kemiri Jagakarsa",
        "id": "4f0a2a88-c632-511a-8aad-ba6c543c13c7"
      },
      {
        "name": "Pejaten Terrace",
        "price": 85500000,
        "pax": 300,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Pejaten Terrace",
        "id": "8994236c-b3f6-58ab-bb68-41b00388bc67"
      },
      {
        "name": "Graha Bimasakti",
        "price": 145500000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Graha Bimasakti",
        "id": "badc4299-eff2-54da-a65d-1ebb05778631"
      },
      {
        "name": "Gedung Elnusa",
        "price": 135500000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Gedung Elnusa",
        "id": "2718f714-4fda-524d-90d2-d20408be840c"
      },
      {
        "name": "Griya Patria",
        "price": 108500000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Griya Patria",
        "id": "ee63b9a4-0b46-533c-99f7-d81b48d071c0"
      },
      {
        "name": "Gd Lemigas",
        "price": 115000000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Gd Lemigas",
        "id": "841cc1cf-7f66-5ae3-877d-b717cb3377fb"
      },
      {
        "name": "Balai Makarti",
        "price": 135000000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Balai Makarti",
        "id": "c1a4c040-011f-5511-961b-4c64b2e98271"
      },
      {
        "name": "Hotel Ambhara",
        "price": 155000000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Hotel Ambhara",
        "id": "d5b3f491-5ddb-53a7-b908-3ffca637f672"
      },
      {
        "name": "PelindoTower",
        "price": 117500000,
        "pax": 500,
        "region": "Jakarta Utara & Barat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "PelindoTower",
        "id": "c205687c-2bc5-5cf6-ab0c-a265b0e67ae5"
      },
      {
        "name": "Masjid Al Muchlisin",
        "price": 126500000,
        "pax": 500,
        "region": "Jakarta Utara & Barat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Masjid Al Muchlisin",
        "id": "6351886f-f0bb-58f2-9cfd-18410563c86c"
      },
      {
        "name": "Gd Hankam Slipi",
        "price": 97500000,
        "pax": 500,
        "region": "Jakarta Utara & Barat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Gd Hankam Slipi",
        "id": "e72ba618-08a8-5a06-a22e-03b2851374a3"
      },
      {
        "name": "Gedung Canopus",
        "price": 107500000,
        "pax": 500,
        "region": "Jakarta Utara & Barat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Gedung Canopus",
        "id": "c7378c3e-cbc5-5e4d-8b26-5ddefc13a738"
      },
      {
        "name": "Yaskum Indonesia",
        "price": 99000000,
        "pax": 500,
        "region": "Jakarta Utara & Barat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Yaskum Indonesia",
        "id": "aacaf58e-63be-5c1e-b5c0-3731fcc5be53"
      },
      {
        "name": "Kartika Zeni",
        "price": 108500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Kartika Zeni",
        "id": "6496e620-f3b2-5713-bbdc-4ebb48260e2f"
      },
      {
        "name": "Sebasa Polri",
        "price": 99000000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Sebasa Polri",
        "id": "f6d6a9ef-25c5-550d-a856-c668b3303870"
      },
      {
        "name": "Sanggita Polri",
        "price": 99000000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Sanggita Polri",
        "id": "08c9e6cc-f43a-5d43-bca1-c00456845f14"
      },
      {
        "name": "SDELOG polri",
        "price": 139500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "SDELOG polri",
        "id": "1e764508-7751-5661-b92b-f880b33ac36f"
      },
      {
        "name": "Luxury INN",
        "price": 135500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Luxury INN",
        "id": "07a4d9c2-84f2-5fa3-9ed6-09738e60de98"
      },
      {
        "name": "Bea Cukai (Gedung Merauke)",
        "price": 175000000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Bea Cukai (Gedung Merauke)",
        "id": "d5d044fd-906c-507d-ad5b-b5133a8f0730"
      },
      {
        "name": "Bea Cukai (Gedung Sabang)",
        "price": 98750000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Bea Cukai (Gedung Sabang)",
        "id": "be74a965-4687-5e4c-a16a-04e24b092f39"
      },
      {
        "name": "Masjid Salman Al Farisi",
        "price": 99500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Masjid Salman Al Farisi",
        "id": "cb60c70e-2545-5b73-a357-6ba55c3233f6"
      },
      {
        "name": "Masjid Shodri Asshidiq",
        "price": 105500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Masjid Shodri Asshidiq",
        "id": "8bba86ac-9070-5723-8c0d-d8611972f9cd"
      },
      {
        "name": "Asrama Haji Pondok Gede",
        "price": 109500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Asrama Haji Pondok Gede",
        "id": "6ee6c7e8-e4d8-505a-ab92-a60f40d1a363"
      },
      {
        "name": "Gedung Sasana Modern",
        "price": 135500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Gedung Sasana Modern",
        "id": "c75b6006-4cc0-5aa8-ba9b-6bdaec5a83da"
      },
      {
        "name": "JGC Clubhouse",
        "price": 139500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "JGC Clubhouse",
        "id": "f747cf4c-134d-5720-8006-2ecbf216e8f6"
      },
      {
        "name": "Puspa Pesona",
        "price": 118500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Puspa Pesona",
        "id": "5a154371-6757-526f-bb9c-c89fd22789ba"
      },
      {
        "name": "Masjid Baitusshidqi Aula PKP",
        "price": 97500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Masjid Baitusshidqi Aula PKP",
        "id": "4a77ddab-7998-5011-a7ab-5f096eb7af4b"
      },
      {
        "name": "Al Fareeda",
        "price": 79500000,
        "pax": 300,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Al Fareeda",
        "id": "95d9acaf-a655-51ce-9b24-de8a0c9b4c9e"
      },
      {
        "name": "Roemah Polonia",
        "price": 77000000,
        "pax": 300,
        "region": "Jakarta Timur",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Roemah Polonia",
        "id": "42092b79-2de3-5972-98fe-c0a2e264feb2"
      },
      {
        "name": "Perpusnas Salemba",
        "price": 112500000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Perpusnas Salemba",
        "id": "b7a3b794-dea4-5c48-bc5d-c4727126ead1"
      },
      {
        "name": "Masjid UI Salemba",
        "price": 98500000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Masjid UI Salemba",
        "id": "875cc5a3-e3f0-5a4d-b17e-0fe87504de38"
      },
      {
        "name": "Hotel Kutaraja",
        "price": 97850000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Hotel Kutaraja",
        "id": "9c3b03eb-bcce-5a82-985e-cc4745412fe3"
      },
      {
        "name": "Hotel Puri Mega",
        "price": 97850000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Hotel Puri Mega",
        "id": "57c2b232-5084-570e-8245-4bafdf7dedd3"
      },
      {
        "name": "Sinergi Hall",
        "price": 105500000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Sinergi Hall",
        "id": "0b9a14d2-0c99-5be9-ae0b-c5ca61412f2f"
      },
      {
        "name": "Graha Marinir",
        "price": 122000000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Graha Marinir",
        "id": "01fe2831-a92c-5f2f-870c-41091c06a5fb"
      },
      {
        "name": "IS Plaza",
        "price": 127500000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "IS Plaza",
        "id": "836b4df9-e777-5dc7-b99f-1e25f04a58e1"
      },
      {
        "name": "Kemang Pratama",
        "price": 117500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Kemang Pratama",
        "id": "6361b957-b004-5d00-a23a-54df118fa3d6"
      },
      {
        "name": "Masjid Nurani Kranji",
        "price": 96500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Masjid Nurani Kranji",
        "id": "ae3daec2-4707-55a9-89a6-6bfc21b31e45"
      },
      {
        "name": "Jambur Djawata",
        "price": 122500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Jambur Djawata",
        "id": "0ff569db-db92-57eb-94a8-80ff8aeeb344"
      },
      {
        "name": "Rhema Convention",
        "price": 115500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Rhema Convention",
        "id": "791c43c8-60ef-590b-923e-c8dd1a06794b"
      },
      {
        "name": "Islamic Center",
        "price": 114500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Islamic Center",
        "id": "7363aa22-7c7f-5dd6-9936-44e35959219e"
      },
      {
        "name": "Depsos Bekasi",
        "price": 102500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Depsos Bekasi",
        "id": "a1cb61aa-105c-52e4-8ca9-981e8f1d79fa"
      },
      {
        "name": "Gedung PUPR",
        "price": 97500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Gedung PUPR",
        "id": "46404615-6628-59a1-935a-d44a784ffa7a"
      },
      {
        "name": "Felfest UI",
        "price": 183500000,
        "pax": 500,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Felfest UI",
        "id": "252cebcf-7bd3-5e6a-8e05-02a378949dc6"
      },
      {
        "name": "Radiant Center",
        "price": 115500000,
        "pax": 500,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Radiant Center",
        "id": "2f2426a4-1aa9-5cce-b77a-1c5335bacd13"
      },
      {
        "name": "Taman Hummus",
        "price": 102500000,
        "pax": 500,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Taman Hummus",
        "id": "9a72173a-fcf7-59fa-a821-4d03ef490e44"
      },
      {
        "name": "Calathea Lutea",
        "price": 146000000,
        "pax": 300,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Calathea Lutea",
        "id": "ffe19b03-98cb-5237-b43d-e11011034604"
      },
      {
        "name": "Heartline Karawaci",
        "price": 103500000,
        "pax": 500,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Heartline Karawaci",
        "id": "64f8743c-6db2-58a6-a860-21a48650ecac"
      },
      {
        "name": "Bata Merah",
        "price": 103850000,
        "pax": 500,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Bata Merah",
        "id": "ebeeb129-4f29-5e9e-97a1-cac6d5c460f7"
      },
      {
        "name": "Derich Garden",
        "price": 77750000,
        "pax": 300,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "Harga total paket Ruby termasuk venue. All In Ruby - kelompok 500 pax",
        "venue": "Derich Garden",
        "id": "9551ed7d-1bdc-5d5f-bac7-8ba5728d4783"
      }
    ],
    "price": 68500000
  },
  {
    "id": "25c7e9ce-aa99-57fb-b177-f35dc5185cf7",
    "name": "Diamond",
    "kind": "non_venue",
    "source": "093120",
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
          "php mapple",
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
        "id": "ba469959-5840-5541-9edd-e44b1c86bd51",
        "name": "Ketentuan Paket dengan Venue",
        "benefits": [
          "BERSIH .. tidak ada biaya lain2",
          "Jam kerja vendor 6 jam ((5 jam acara + 1 jam clear up))"
        ]
      }
    ],
    "variants": [
      {
        "name": "300 pax",
        "pax": 300,
        "price": 92500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "0a51bb93-c634-5eb1-a0a0-c61e40bd91cc"
      },
      {
        "name": "400 pax",
        "pax": 400,
        "price": 101750000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "5219c19c-5fb9-5d17-8897-29daae1fb01b"
      },
      {
        "name": "500 pax",
        "pax": 500,
        "price": 109500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "e96a67a5-1cdc-5c57-9559-65131c6dc31e"
      },
      {
        "name": "600 pax",
        "pax": 600,
        "price": 116500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "1ad14763-81a6-5672-bbb9-3b013404cddf"
      },
      {
        "name": "800 pax",
        "pax": 800,
        "price": 133500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "8f07cfc4-67fd-5a93-bd31-08b562fb54de"
      },
      {
        "name": "1000 pax",
        "pax": 1000,
        "price": 149500000,
        "region": "",
        "notes": "",
        "venue": "",
        "id": "3f76db32-b0db-551a-8979-fc84db8f51a3"
      },
      {
        "name": "Beacukai (Merauke)",
        "price": 175000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Beacukai (Merauke)",
        "id": "f4eedce7-a903-5243-9edc-290cf460c1c2"
      },
      {
        "name": "K-Link Tower",
        "price": 225000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "K-Link Tower",
        "id": "11eb662d-2483-50f0-9f25-209c4692f78d"
      },
      {
        "name": "Hotel Ambhara (Grand Ballroom)",
        "price": 183000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Hotel Ambhara (Grand Ballroom)",
        "id": "65aefe5f-b17c-516e-a344-bdd7f3bf9c76"
      },
      {
        "name": "Nyi Ageng Serang",
        "price": 135000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Nyi Ageng Serang",
        "id": "d73e1fa4-9a9c-5116-8e6b-9d25fee60758"
      },
      {
        "name": "Gd Lemigas",
        "price": 133500000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Gd Lemigas",
        "id": "df54af4e-a310-5fb3-801a-f1d4053dd61b"
      },
      {
        "name": "Nuwansa BRIN",
        "price": 189000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Nuwansa BRIN",
        "id": "298dfe14-4051-526f-873e-8c5b00e2223d"
      },
      {
        "name": "Sasana Modern",
        "price": 139500000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Sasana Modern",
        "id": "774e5f34-8765-5ca3-9e32-d09ca106e21c"
      },
      {
        "name": "Calathea Lutea",
        "price": 141000000,
        "pax": 300,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Calathea Lutea",
        "id": "0d583da1-3de0-5deb-9fcb-a50df2d9ccf2"
      },
      {
        "name": "Aula Buya Hamka",
        "price": 142000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Aula Buya Hamka",
        "id": "d5420a6b-ca55-5a0a-bed0-3a004379d4f1"
      },
      {
        "name": "Auditorium Deptan",
        "price": 220000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Auditorium Deptan",
        "id": "e543a696-e4ad-5f43-814e-c3d750551ccc"
      },
      {
        "name": "Graha Marinir",
        "price": 135000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Harga total paket Diamond termasuk venue. Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Graha Marinir",
        "id": "2d4a384f-2d90-552d-886d-d3a8f6d6ea95"
      }
    ],
    "price": 92500000
  }
]$catalog$::jsonb;
BEGIN
 SELECT id,has_subcategories INTO category_key,uses_children FROM organizer.package_categories
 WHERE lower(btrim(name))=lower(btrim(category_name));
 IF category_key IS NULL THEN RAISE EXCEPTION 'Kategori Nasional belum ditemukan.'; END IF;
 IF uses_children THEN
  SELECT id INTO subcategory_key FROM organizer.package_subcategories
  WHERE category_id=category_key AND lower(btrim(name))=lower(btrim(subcategory_name));
  IF subcategory_key IS NULL THEN RAISE EXCEPTION 'Kategori Nasional menggunakan subkategori. Isi subcategory_name di awal query.'; END IF;
 ELSIF nullif(btrim(subcategory_name),'') IS NOT NULL THEN
  RAISE EXCEPTION 'Kategori ini tidak menggunakan subkategori. Isi subcategory_name dengan NULL.';
 END IF;
 UPDATE organizer.package_categories SET is_active=true WHERE id=category_key;
 UPDATE organizer.package_subcategories SET is_active=true WHERE id=subcategory_key;
 FOR p IN SELECT value FROM jsonb_array_elements(catalog) LOOP
  IF EXISTS(SELECT 1 FROM organizer.packages WHERE id=(p->>'id')::uuid
    AND (category_id<>category_key OR subcategory_id IS DISTINCT FROM subcategory_key)) THEN
   RAISE EXCEPTION 'Paket % dari seed lama berada pada kategori berbeda. Periksa relasinya sebelum menjalankan perbaikan.',p->>'name';
  END IF;
  SELECT id INTO target_key FROM organizer.packages
  WHERE category_id=category_key AND subcategory_id IS NOT DISTINCT FROM subcategory_key
    AND (id=(p->>'id')::uuid OR lower(btrim(name)) IN (lower(p->>'name'),lower((p->>'name')||' Non Venue')))
  ORDER BY (id=(p->>'id')::uuid) DESC,id LIMIT 1;
  target_key:=coalesce(target_key,(p->>'id')::uuid);
  keep_ids:=array_append(keep_ids,target_key);
  INSERT INTO organizer.packages(id,name,category_id,subcategory_id,package_kind,price,price_from,benefits,sort_order,status)
  VALUES(target_key,p->>'name',category_key,subcategory_key,'non_venue',(p->>'price')::bigint,true,
    (SELECT jsonb_agg(section->>'name') FROM jsonb_array_elements(p->'sections') section),
    (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages),'draft') ON CONFLICT(id) DO NOTHING;
  n:=0;
  FOR s IN SELECT value FROM jsonb_array_elements(p->'sections') LOOP
   IF EXISTS(SELECT 1 FROM organizer.package_sections d JOIN organizer.packages old ON old.id=d.package_id
     WHERE d.id=(s->>'id')::uuid AND d.package_id<>target_key
     AND NOT(old.category_id=category_key AND old.subcategory_id IS NOT DISTINCT FROM subcategory_key
       AND ((p->>'name'='Ruby' AND old.name='All In Package Ruby') OR (p->>'name'='Diamond' AND old.name='Diamond Gedung Premium')))) THEN
    RAISE EXCEPTION 'ID rincian % sudah dipakai paket lain. Periksa data duplikat terlebih dahulu.',s->>'name';
   END IF;
   INSERT INTO organizer.package_sections(id,package_id,name,benefits,sort_order,status)
   VALUES((s->>'id')::uuid,target_key,s->>'name',s->'benefits',n,'published')
   ON CONFLICT(id) DO UPDATE SET package_id=EXCLUDED.package_id,name=EXCLUDED.name,benefits=EXCLUDED.benefits,sort_order=EXCLUDED.sort_order,status='published';
   n:=n+1;
  END LOOP;
  n:=0;
  FOR v IN SELECT value FROM jsonb_array_elements(p->'variants') LOOP
   venue_key:=NULL;
   IF coalesce(v->>'venue','')<>'' THEN
    SELECT id INTO venue_key FROM organizer.venues WHERE lower(btrim(name))=lower(btrim(v->>'venue'))
      AND lower(btrim(region))=lower(btrim(v->>'region')) ORDER BY id LIMIT 1;
    venue_key:=coalesce(venue_key,md5('20261123:venue:'||lower(v->>'venue')||':'||(v->>'region'))::uuid);
    INSERT INTO organizer.venues(id,name,region,sort_order) VALUES(venue_key,v->>'venue',v->>'region',n) ON CONFLICT(id) DO NOTHING;
   END IF;
   IF EXISTS(SELECT 1 FROM organizer.package_variants d JOIN organizer.packages old ON old.id=d.package_id
     WHERE d.id=(v->>'id')::uuid AND d.package_id<>target_key
     AND NOT(old.category_id=category_key AND old.subcategory_id IS NOT DISTINCT FROM subcategory_key
       AND ((p->>'name'='Ruby' AND old.name='All In Package Ruby') OR (p->>'name'='Diamond' AND old.name='Diamond Gedung Premium')))) THEN
    RAISE EXCEPTION 'ID harga % sudah dipakai paket lain. Periksa data duplikat terlebih dahulu.',v->>'name';
   END IF;
   INSERT INTO organizer.package_variants(id,package_id,name,pax,venue_id,price,notes,sort_order,status)
   VALUES((v->>'id')::uuid,target_key,v->>'name',(v->>'pax')::integer,venue_key,(v->>'price')::bigint,nullif(v->>'notes',''),n,'published')
   ON CONFLICT(id) DO UPDATE SET package_id=EXCLUDED.package_id,name=EXCLUDED.name,pax=EXCLUDED.pax,venue_id=EXCLUDED.venue_id,notes=EXCLUDED.notes,price=EXCLUDED.price,sort_order=EXCLUDED.sort_order,status='published';
   n:=n+1;
  END LOOP;
  UPDATE organizer.packages SET name=p->>'name',package_kind='non_venue',price=(p->>'price')::bigint,price_from=true,
    benefits=(SELECT jsonb_agg(section->>'name') FROM jsonb_array_elements(p->'sections') section),status='published'
    WHERE id=target_key;
 END LOOP;
 FOR p IN SELECT value FROM jsonb_array_elements(catalog) LOOP
  SELECT id INTO target_key FROM organizer.packages WHERE id=ANY(keep_ids) AND name=p->>'name';
  UPDATE organizer.packages target SET background_media_id=coalesce(target.background_media_id,old.background_media_id),
    service_id=coalesce(target.service_id,old.service_id)
  FROM organizer.packages old WHERE target.id=target_key AND old.category_id=category_key
    AND old.subcategory_id IS NOT DISTINCT FROM subcategory_key
    AND ((p->>'name'='Ruby' AND old.name='All In Package Ruby') OR (p->>'name'='Diamond' AND old.name='Diamond Gedung Premium'));
  UPDATE organizer.package_photos f SET package_id=target_key FROM organizer.packages old
  WHERE old.id=f.package_id AND old.category_id=category_key AND old.subcategory_id IS NOT DISTINCT FROM subcategory_key
    AND ((p->>'name'='Ruby' AND old.name='All In Package Ruby') OR (p->>'name'='Diamond' AND old.name='Diamond Gedung Premium'));
  UPDATE organizer.package_vendors f SET package_id=target_key FROM organizer.packages old
  WHERE NOT EXISTS(SELECT 1 FROM organizer.package_vendors existing WHERE existing.package_id=target_key
    AND existing.vendor_id=f.vendor_id AND existing.is_included=f.is_included AND existing.price=f.price
    AND existing.notes IS NOT DISTINCT FROM f.notes) AND old.id=f.package_id AND old.category_id=category_key AND old.subcategory_id IS NOT DISTINCT FROM subcategory_key
    AND ((p->>'name'='Ruby' AND old.name='All In Package Ruby') OR (p->>'name'='Diamond' AND old.name='Diamond Gedung Premium'));
 END LOOP;
 UPDATE organizer.packages SET status='draft'
 WHERE category_id=category_key AND subcategory_id IS NOT DISTINCT FROM subcategory_key
 AND NOT(id=ANY(keep_ids)) AND lower(btrim(name)) IN (
  'bronze','bronze non venue','ruby','ruby non venue','diamond','diamond non venue',
  'hotel & resto 100 pax','hotel & resto 200 pax','hotel & resto 300 pax',
  'all in package ruby','diamond gedung premium'
 );
END $repair$;
COMMIT;

-- The three main packages must return status published and type non_venue.
SELECT p.id,p.name,p.package_kind,p.status,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.venue_id IS NULL AND v.status='published') AS harga_non_venue,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.venue_id IS NOT NULL AND v.status='published') AS harga_total_dengan_venue,
 (SELECT count(*) FROM organizer.package_sections s WHERE s.package_id=p.id AND s.status='published') AS kelompok_rincian
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
WHERE lower(btrim(c.name))='nasional' AND lower(btrim(p.name)) IN ('bronze','ruby','diamond')
ORDER BY p.price,p.id;
