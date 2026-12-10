-- Owner-confirmed Hotel & Resto All In, catering from the venue; WO Full Day Rp8.500.000.
-- Run AFTER 202612070001_package_catering_source.sql. Uses Adat / Batak, as clarified by the owner.
-- Stored venue prices are total offers and are not added to Non Venue package prices.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $confirm$
DECLARE
 category_name text := 'Adat';
 subcategory_name text := 'Batak';
 category_key uuid; child_key uuid; uses_children boolean;
 package_key uuid; venue_key uuid; section_key uuid; n integer;
 wo_category uuid; wo_child uuid; wo_package uuid; wo_uses_children boolean;
 p jsonb; v jsonb;
 wo_benefits jsonb := '["6 professional crew","1 wedding content creator","1x meeting concept","1x final meeting all vendor H-14","Rundown & follow up vendor","Loading barang H-1"]'::jsonb;
 hotels jsonb := $hotels$[
  {
    "id": "8a40515f-0b0c-5ed9-8901-2b3c28186e30",
    "name": "Hotel & Resto 100 pax",
    "variants": [
      {
        "name": "Hotel Cordela Senen",
        "price": 53850000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Hotel Cordela Senen",
        "id": "9f5b7307-59eb-5220-9d1a-a61d223f03fe"
      },
      {
        "name": "H! Hotel Senen",
        "price": 53850000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "H! Hotel Senen",
        "id": "7c2fc6ad-69d7-5c86-b746-4d5e277bfceb"
      },
      {
        "name": "Hotel 88 Fatmawati",
        "price": 53850000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Hotel 88 Fatmawati",
        "id": "dfa22be7-e36c-57cb-be45-958b3f1ca3da"
      },
      {
        "name": "Sotis Pejompongan",
        "price": 62250000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Sotis Pejompongan",
        "id": "484694db-b530-531a-aa39-7104d9114f48"
      },
      {
        "name": "Daima Norwood",
        "price": 62850000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Daima Norwood",
        "id": "fad12f0c-8f6e-52fe-936f-ed013cb43340"
      },
      {
        "name": "Hotel Ibis Tamarin",
        "price": 53750000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Hotel Ibis Tamarin",
        "id": "3589df6e-056c-5833-aae7-d81a6f44f7ff"
      },
      {
        "name": "Posto Dormire Hotel",
        "price": 63750000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Posto Dormire Hotel",
        "id": "7f659891-b608-5bc1-acdd-24a32aae31d2"
      },
      {
        "name": "Hotel Diradja",
        "price": 65250000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Hotel Diradja",
        "id": "7d70639b-2ff0-5b16-9954-0c04af4e4523"
      },
      {
        "name": "Fieris",
        "price": 70500000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Fieris",
        "id": "1f60e84c-a92a-5211-9f79-5cc427afd6e9"
      },
      {
        "name": "Hotel Harper MT Haryono",
        "price": 77750000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Hotel Harper MT Haryono",
        "id": "2e026420-598b-557f-bc6a-d1c4442a9ff4"
      },
      {
        "name": "Whiz Poin Simatupang",
        "price": 79750000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Whiz Poin Simatupang",
        "id": "9fba5c64-2181-5f35-8594-ac11a6bdd777"
      },
      {
        "name": "Tjikini Lima",
        "price": 82750000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Tjikini Lima",
        "id": "b7717336-0b3d-597b-a341-1b869a47ed53"
      },
      {
        "name": "Santika Kelapa Gading",
        "price": 88250000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Santika Kelapa Gading",
        "id": "f9933f9f-7818-53d4-ab69-42d5900bdd17"
      },
      {
        "name": "El Royal",
        "price": 88750000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "El Royal",
        "id": "291221e0-c225-5c14-b530-fd6413fd8ed1"
      },
      {
        "name": "Hotel Manhattan",
        "price": 93750000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Hotel Manhattan",
        "id": "3eec1224-7623-595b-9b93-f9ece29f78ed"
      },
      {
        "name": "Hotel Sunlake",
        "price": 93250000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Hotel Sunlake",
        "id": "5ca8b18d-9b37-53fd-8c2b-726f7ee29854"
      },
      {
        "name": "Swissbell Pondok Indah",
        "price": 108000000,
        "pax": 150,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Swissbell Pondok Indah",
        "id": "344d6bfe-8413-5ed7-95b5-36d46e18c439"
      },
      {
        "name": "Resto Ayam Kriwil",
        "price": 60500000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Resto Ayam Kriwil",
        "id": "d6ff55e2-4188-5f26-a320-a361d9bb8088"
      },
      {
        "name": "Resto Griyo Kulo",
        "price": 60500000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Resto Griyo Kulo",
        "id": "6f6a611c-8ecb-5b9b-a553-3cf3e28700b4"
      },
      {
        "name": "Handayani Prima",
        "price": 60500000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Handayani Prima",
        "id": "eb7ff2f7-def6-51fb-9ff0-6d9a530cf4bf"
      },
      {
        "name": "Resto Bale Bengong",
        "price": 60500000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Resto Bale Bengong",
        "id": "9b336f79-3076-57ab-9830-7636b1439a57"
      },
      {
        "name": "Wajan Sunda",
        "price": 60500000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Wajan Sunda",
        "id": "cece6a79-6ae0-51bf-b2d4-1a1a6373f89a"
      },
      {
        "name": "Terasa Culinary",
        "price": 70750000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Terasa Culinary",
        "id": "8b327d44-018e-56a7-a2d2-7bc97a6bf7fa"
      },
      {
        "name": "Batavia Marina",
        "price": 123000000,
        "pax": 100,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 100 pax",
        "venue": "Batavia Marina",
        "id": "28f966ee-a74e-536b-8b8f-e7f26b64dadf"
      },
      {
        "name": "Hotel Maxone HI",
        "price": 53850000,
        "pax": 100,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Hotel Maxone HI",
        "id": "95dd221c-7e8e-51a5-9ca8-041e1aed5fde"
      },
      {
        "name": "Bumbu Desa HI",
        "price": 60450000,
        "pax": 100,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Bumbu Desa HI",
        "id": "1f0166a0-933e-5491-938d-b67bbc8bc4bb"
      },
      {
        "name": "Riung Tenda HI",
        "price": 60450000,
        "pax": 100,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Riung Tenda HI",
        "id": "1a34a41f-a8c1-59ad-b839-44d304b58a81"
      },
      {
        "name": "Ikan Bakar Cianjur HI",
        "price": 60450000,
        "pax": 100,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Ikan Bakar Cianjur HI",
        "id": "a4f5ae93-5954-51ac-95b8-bc6f5bb79783"
      },
      {
        "name": "Aston Imperial",
        "price": 67750000,
        "pax": 100,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Aston Imperial",
        "id": "dbb3379d-eab0-5a68-9154-ca8969fb187b"
      },
      {
        "name": "Amaroosa Grande",
        "price": 67450000,
        "pax": 100,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Amaroosa Grande",
        "id": "777111c0-0b08-56fc-b677-54ffd3fd956d"
      },
      {
        "name": "Pendopo Uti",
        "price": 70500000,
        "pax": 100,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Pendopo Uti",
        "id": "0ab263b7-efb1-598f-aee8-c4a714fa6994"
      },
      {
        "name": "Omah Kebon",
        "price": 72750000,
        "pax": 100,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Omah Kebon",
        "id": "7573de1b-37bc-5ca7-9dcd-5ece47da3e40"
      },
      {
        "name": "Kebon Ulin",
        "price": 74200000,
        "pax": 100,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Kebon Ulin",
        "id": "532f6639-d7c1-5b5d-a6b4-019ea2d62255"
      },
      {
        "name": "Kemang Pratama Sport Club",
        "price": 83400000,
        "pax": 100,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Kemang Pratama Sport Club",
        "id": "4a286201-bfea-5d2d-b0a9-968b9e30c629"
      },
      {
        "name": "Joglo House (Tangsel)",
        "price": 80500000,
        "pax": 100,
        "region": "Tangsel",
        "notes": "Kelompok Hotel & Resto 100 pax - BEKASI",
        "venue": "Joglo House (Tangsel)",
        "id": "77a09842-69f6-5db2-bcef-6fbd6185c0c4"
      }
    ],
    "price": 53750000
  },
  {
    "id": "10e5c735-3a82-5243-bb03-a0c949f7823a",
    "name": "Hotel & Resto 200 pax",
    "variants": [
      {
        "name": "H! Hotel Senen",
        "price": 73500000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "H! Hotel Senen",
        "id": "114b3474-6edd-5728-b324-4378bae3da9c"
      },
      {
        "name": "Hotel Tamarin",
        "price": 73950000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Hotel Tamarin",
        "id": "875c8e81-7e3c-594e-8ad2-7be748c2aa7b"
      },
      {
        "name": "Hotel Cordela Senen",
        "price": 76750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Hotel Cordela Senen",
        "id": "3f6bfb11-f4d6-5dc1-9806-2dbc41503354"
      },
      {
        "name": "Hotel Sotis Pejompongan",
        "price": 80750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Hotel Sotis Pejompongan",
        "id": "abfe8d7e-38d6-5b2c-8db8-86419c8f4bfe"
      },
      {
        "name": "Hotel 88 Fatmawati",
        "price": 80750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Hotel 88 Fatmawati",
        "id": "aa7a6fff-54c4-5ce5-a675-9ab88e41f7e7"
      },
      {
        "name": "Daima Norwood",
        "price": 86950000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Daima Norwood",
        "id": "03344c95-0ca5-5b7a-a51f-55eee3aa08a7"
      },
      {
        "name": "Posto Dormire Hotel",
        "price": 89250000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Posto Dormire Hotel",
        "id": "6212d2a5-4798-575a-8c2c-38b0d906abee"
      },
      {
        "name": "Hotel Diradja",
        "price": 89450000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Hotel Diradja",
        "id": "6aec12a8-69d8-5b34-bb57-8d56b9914f08"
      },
      {
        "name": "Fieris",
        "price": 97750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Fieris",
        "id": "92ecdaac-07ce-5af5-8b7e-21978057e691"
      },
      {
        "name": "Hotel Harper MT Haryono",
        "price": 107750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Hotel Harper MT Haryono",
        "id": "2ea931b8-b73f-5cc5-b80b-a9ca5386554c"
      },
      {
        "name": "Whiz Poin Simatupang",
        "price": 107450000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Whiz Poin Simatupang",
        "id": "f71da819-5997-548f-9fe8-d7532acc6b07"
      },
      {
        "name": "Santika Kelapa Gading",
        "price": 126750000,
        "pax": 250,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Santika Kelapa Gading",
        "id": "619ff347-34c0-5403-b9fa-a29e6e82835b"
      },
      {
        "name": "El Royal",
        "price": 131750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "El Royal",
        "id": "6371529f-2896-5032-b5e5-011eaf5a77c6"
      },
      {
        "name": "Hotel Manhattan",
        "price": 137250000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Hotel Manhattan",
        "id": "f78fa420-8c7e-5f6e-a346-ce7b45cc4bc4"
      },
      {
        "name": "Hotel Sunlake",
        "price": 137750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Hotel Sunlake",
        "id": "8c944bb8-5f80-50b8-b437-25cfe6a43f42"
      },
      {
        "name": "Swissbell Pondok Indah",
        "price": 137750000,
        "pax": 250,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Swissbell Pondok Indah",
        "id": "073b2e34-e8c6-5202-b2b8-447eae691d4e"
      },
      {
        "name": "Studio DK",
        "price": 87500000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Studio DK",
        "id": "1e2c8034-3c70-5dd0-956b-d06a7702369c"
      },
      {
        "name": "Resto Griyo Kulo",
        "price": 78750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Resto Griyo Kulo",
        "id": "343866d3-deaa-529a-bec6-2057098719ed"
      },
      {
        "name": "Resto Bale Bengong",
        "price": 78750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Resto Bale Bengong",
        "id": "fff315d2-17cb-52a0-a670-5b20fc7034d2"
      },
      {
        "name": "Handayani Prima",
        "price": 78750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Handayani Prima",
        "id": "a77160b2-61ab-54d6-a58e-1918c3f7292c"
      },
      {
        "name": "Resto Ayam Kriwil",
        "price": 68600000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Resto Ayam Kriwil",
        "id": "5a438df4-9f20-55a6-abd6-797360ec8423"
      },
      {
        "name": "Wajan Sunda",
        "price": 83250000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Wajan Sunda",
        "id": "44c8968e-26b6-57f0-b276-08e6d0bbf5d9"
      },
      {
        "name": "Bale Nusa",
        "price": 110500000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Bale Nusa",
        "id": "59a7f918-ff4c-57d7-892a-41696774f4d8"
      },
      {
        "name": "Batavia Marina",
        "price": 143750000,
        "pax": 200,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 200 pax",
        "venue": "Batavia Marina",
        "id": "5ecebc7e-e7a9-5bc1-82b9-22461c3603d4"
      },
      {
        "name": "Hotel Maxone HI",
        "price": 73850000,
        "pax": 200,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
        "venue": "Hotel Maxone HI",
        "id": "73271808-7012-5ce7-b41d-b012383d073e"
      },
      {
        "name": "Bumbu Desa HI",
        "price": 78500000,
        "pax": 200,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
        "venue": "Bumbu Desa HI",
        "id": "289ba9d4-a072-5ed9-8bd7-78bdfe891f4e"
      },
      {
        "name": "Riung Tenda HI",
        "price": 82450000,
        "pax": 200,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
        "venue": "Riung Tenda HI",
        "id": "dfe17627-be41-5ab5-994d-7f7ddfd994d1"
      },
      {
        "name": "Pendopo Uti",
        "price": 84750000,
        "pax": 200,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
        "venue": "Pendopo Uti",
        "id": "78899a71-0ed0-5e60-a4b1-40c2c6a43957"
      },
      {
        "name": "Kebon Ulin",
        "price": 89400000,
        "pax": 200,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
        "venue": "Kebon Ulin",
        "id": "7cbfdf4f-f6da-5c5f-85ed-4eddb5e91e6c"
      },
      {
        "name": "Omah Kebon",
        "price": 91850000,
        "pax": 200,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
        "venue": "Omah Kebon",
        "id": "5076a92a-5750-58af-9498-d75ffb960bec"
      },
      {
        "name": "Kemang Pratama",
        "price": 99500000,
        "pax": 200,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
        "venue": "Kemang Pratama",
        "id": "5622049e-ffb2-5986-9e9e-747a04c539e2"
      },
      {
        "name": "Amaroosa Grande",
        "price": 112850000,
        "pax": 200,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
        "venue": "Amaroosa Grande",
        "id": "497d3b10-5343-5c5d-8198-9378f20ae31a"
      },
      {
        "name": "Aston Imperial",
        "price": 113500000,
        "pax": 200,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
        "venue": "Aston Imperial",
        "id": "6fe5e84c-124e-5ad9-8098-2dd497f1f5aa"
      },
      {
        "name": "Joglo House (Tangsel)",
        "price": 90400000,
        "pax": 200,
        "region": "Tangsel",
        "notes": "Kelompok Hotel & Resto 200 pax - BEKASI",
        "venue": "Joglo House (Tangsel)",
        "id": "bab8f833-577a-5156-8e22-c48ad5af1aff"
      }
    ],
    "price": 68600000
  },
  {
    "id": "052735fc-53b1-5599-baf3-3fcda0422a9d",
    "name": "Hotel & Resto 300 pax",
    "variants": [
      {
        "name": "DERICH GARDEN",
        "price": 82750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "DERICH GARDEN",
        "id": "dadddb63-3370-5f36-8fd7-e4c0541a4d4b"
      },
      {
        "name": "Roemah Polonia",
        "price": 80000000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Roemah Polonia",
        "id": "ebf473ad-4531-5ddc-9cfd-69b86a507385"
      },
      {
        "name": "H! Hotel Senen",
        "price": 90500000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "H! Hotel Senen",
        "id": "fd185eab-e34e-5d03-87f6-ac46a2a4a396"
      },
      {
        "name": "Hotel Ibis Tamarin",
        "price": 90950000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Hotel Ibis Tamarin",
        "id": "d1e6bc29-fd82-5730-a32e-36a999bacbd1"
      },
      {
        "name": "Hotel Cordela Senen",
        "price": 96750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Hotel Cordela Senen",
        "id": "5714d5e4-e21c-588a-942d-62e801c4c16f"
      },
      {
        "name": "Hotel 88 Fatmawati",
        "price": 97750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Hotel 88 Fatmawati",
        "id": "3c887964-da40-5d4c-b38b-2e84a33deccc"
      },
      {
        "name": "Sotis Pejompongan",
        "price": 99500000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Sotis Pejompongan",
        "id": "5a5a35ae-fc58-5a18-b1e9-d37a85b0ef6e"
      },
      {
        "name": "Daima Norwood",
        "price": 102850000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Daima Norwood",
        "id": "a9af79ec-0d86-5763-86da-5699b29a28ae"
      },
      {
        "name": "Posto Dormire Hotel",
        "price": 104250000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Posto Dormire Hotel",
        "id": "3bb152ba-ce72-5763-ba32-c055b827227f"
      },
      {
        "name": "Hotel Diradja",
        "price": 113750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Hotel Diradja",
        "id": "dbc72e28-73b4-5869-b165-b98a5207a7a6"
      },
      {
        "name": "Fieris",
        "price": 125250000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Fieris",
        "id": "37f6b39d-31ce-5d0e-af0a-416095a93df1"
      },
      {
        "name": "Leisure Inn",
        "price": 120750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Leisure Inn",
        "id": "2dda286c-9bf1-508f-83bd-f067c6c2b50e"
      },
      {
        "name": "Harper MT Haryono",
        "price": 170750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Harper MT Haryono",
        "id": "532a86a3-e7c7-5335-a9ea-1da0ebcab8d5"
      },
      {
        "name": "Whiz Poin Simatupang",
        "price": 134750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Whiz Poin Simatupang",
        "id": "599e0860-3b20-5e34-a735-013185cae814"
      },
      {
        "name": "Santika Kelapa Gading",
        "price": 139500000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Santika Kelapa Gading",
        "id": "a7d4ecff-420a-5791-83ba-6efbd7088337"
      },
      {
        "name": "Santika Bintaro",
        "price": 182500000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Santika Bintaro",
        "id": "8ea74258-5ed1-5882-bfaa-0ec3fc5d2cb9"
      },
      {
        "name": "Santika Slipi",
        "price": 182750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Santika Slipi",
        "id": "cdf0079f-74b2-55df-bd6c-d4f5d4b1bbec"
      },
      {
        "name": "El Royal",
        "price": 185750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "El Royal",
        "id": "d3f4b6f9-7128-59cd-a706-0e5629ac0c7a"
      },
      {
        "name": "Hotel Manhattan",
        "price": 215250000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Hotel Manhattan",
        "id": "73d67895-edb9-5192-8661-6f9808441a2d"
      },
      {
        "name": "Hotel Sunlake",
        "price": 205750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Hotel Sunlake",
        "id": "d8505dc1-1172-598c-82c4-2f7f102edaa5"
      },
      {
        "name": "Swissbell Pondok Indah",
        "price": 205750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Swissbell Pondok Indah",
        "id": "e1458a92-3171-5142-8b10-0b277cde2b8c"
      },
      {
        "name": "Studio DK97",
        "price": 107000000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Studio DK97",
        "id": "5b123cb1-5c94-53b2-9616-ccb6219184b4"
      },
      {
        "name": "Resto Bale Bengong",
        "price": 90750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Resto Bale Bengong",
        "id": "8821d2a3-3c27-54aa-85a3-7f705229f951"
      },
      {
        "name": "Resto Griyo Kulo",
        "price": 90750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Resto Griyo Kulo",
        "id": "4c8590ff-9140-5ff9-9604-2324850acea3"
      },
      {
        "name": "Arosa Hotel",
        "price": 190000000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Arosa Hotel",
        "id": "b0719ce5-a642-5db4-a4f8-59c829e55dd4"
      },
      {
        "name": "Casakhasa Bistro",
        "price": 140450000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Casakhasa Bistro",
        "id": "b9719162-3c06-54f3-9584-a797b59861d7"
      },
      {
        "name": "Batavia Marina",
        "price": 220750000,
        "pax": 300,
        "region": "Belum dicantumkan",
        "notes": "Kelompok Hotel & Resto 300 pax",
        "venue": "Batavia Marina",
        "id": "c09a4177-9a1c-58ef-a82b-edfa4fe8d536"
      },
      {
        "name": "Kebon Ulin",
        "price": 99500000,
        "pax": 250,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
        "venue": "Kebon Ulin",
        "id": "8961a15a-2658-55ea-9eba-f7e78cdd81d9"
      },
      {
        "name": "Pendopo Uti",
        "price": 106750000,
        "pax": 300,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
        "venue": "Pendopo Uti",
        "id": "72f31108-14bf-52cd-b860-69fcb8963a0f"
      },
      {
        "name": "Omah Kebon",
        "price": 106750000,
        "pax": 300,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
        "venue": "Omah Kebon",
        "id": "f5983744-ffdb-5c16-9a26-6c2fc55a6d87"
      },
      {
        "name": "Kemang Pratama",
        "price": 112250000,
        "pax": 300,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
        "venue": "Kemang Pratama",
        "id": "b2f03f3d-fa37-5826-ae7c-81360cae6039"
      },
      {
        "name": "Amaroosa Grande",
        "price": 155850000,
        "pax": 300,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
        "venue": "Amaroosa Grande",
        "id": "ce751f19-06fc-5676-8c1d-b99ddd0a7a88"
      },
      {
        "name": "Aston Imperial",
        "price": 155450000,
        "pax": 300,
        "region": "Bekasi",
        "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
        "venue": "Aston Imperial",
        "id": "23d78b94-754a-5a02-acae-0ee47e898ef6"
      },
      {
        "name": "Joglo House (Tangsel)",
        "price": 110750000,
        "pax": 300,
        "region": "Tangsel",
        "notes": "Kelompok Hotel & Resto 300 pax - BEKASI",
        "venue": "Joglo House (Tangsel)",
        "id": "a4a1af96-f780-52b6-baba-2ce28319aa75"
      }
    ],
    "price": 80000000
  }
]$hotels$::jsonb;
BEGIN
 INSERT INTO organizer.package_categories(name,has_subcategories,sort_order) VALUES(category_name,true,1) ON CONFLICT DO NOTHING;
 SELECT id,has_subcategories INTO category_key,uses_children FROM organizer.package_categories
 WHERE lower(btrim(name))=lower(btrim(category_name));
 IF category_key IS NULL THEN RAISE EXCEPTION 'Kategori Adat belum ditemukan.'; END IF;
 IF NOT uses_children THEN RAISE EXCEPTION 'Kategori Adat harus menggunakan subkategori agar paket bisa dimasukkan ke Batak.'; END IF;
 INSERT INTO organizer.package_subcategories(category_id,name,sort_order) VALUES(category_key,subcategory_name,0) ON CONFLICT DO NOTHING;
 IF uses_children THEN
  SELECT id INTO child_key FROM organizer.package_subcategories
  WHERE category_id=category_key AND lower(btrim(name))=lower(btrim(subcategory_name));
  IF child_key IS NULL THEN RAISE EXCEPTION 'Isi subcategory_name sesuai subkategori Adat yang dipakai.'; END IF;
 ELSIF nullif(btrim(subcategory_name),'') IS NOT NULL THEN
  RAISE EXCEPTION 'Kategori ini tidak menggunakan subkategori. Isi subcategory_name dengan NULL.';
 END IF;
 UPDATE organizer.package_categories SET is_active=true WHERE id=category_key;
 UPDATE organizer.package_subcategories SET is_active=true WHERE id=child_key;
 UPDATE organizer.packages p SET catering_source='package'
 WHERE p.category_id=(SELECT id FROM organizer.package_categories WHERE lower(btrim(name))='nasional') AND p.package_kind='non_venue'
   AND lower(btrim(p.name)) IN ('bronze','bronze non venue','ruby','ruby non venue','diamond','diamond non venue');
 FOR p IN SELECT value FROM jsonb_array_elements(hotels) LOOP
  IF EXISTS(SELECT 1 FROM organizer.packages WHERE id=(p->>'id')::uuid
    AND (category_id<>category_key OR subcategory_id IS DISTINCT FROM child_key)
    AND category_id NOT IN (SELECT id FROM organizer.package_categories WHERE lower(btrim(name))='nasional')) THEN
   RAISE EXCEPTION 'Paket % dari seed lama berada pada kategori berbeda. Periksa relasinya.',p->>'name';
  END IF;
  SELECT id INTO package_key FROM organizer.packages
  WHERE ((category_id=category_key AND subcategory_id IS NOT DISTINCT FROM child_key)
    OR category_id IN (SELECT id FROM organizer.package_categories WHERE lower(btrim(name))='nasional'))
   AND (id=(p->>'id')::uuid OR lower(btrim(name))=lower(p->>'name'))
  ORDER BY (id=(p->>'id')::uuid) DESC,id LIMIT 1;
  package_key:=coalesce(package_key,(p->>'id')::uuid);
  INSERT INTO organizer.packages(id,name,category_id,subcategory_id,package_kind,price,price_from,catering_source,benefits,sort_order,status)
  VALUES(package_key,p->>'name',category_key,child_key,'all_in',(p->>'price')::bigint,true,'venue',
   '["Venue termasuk dalam paket","Catering disediakan oleh venue"]'::jsonb,
   (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages),'draft') ON CONFLICT(id) DO NOTHING;
  UPDATE organizer.packages SET category_id=category_key,subcategory_id=child_key,package_kind='all_in',catering_source='venue',price=(p->>'price')::bigint,price_from=true WHERE id=package_key;
  section_key:=md5('owner-confirmed-venue-catering:'||package_key::text)::uuid;
  INSERT INTO organizer.package_sections(id,package_id,name,benefits,review_note,sort_order,status)
  VALUES(section_key,package_key,'Venue & Catering',
   '["Venue termasuk dalam paket.","Catering disediakan oleh venue.","Harga pada pilihan venue merupakan harga total paket sesuai jumlah pax yang tercantum."]'::jsonb,
   'Owner mengonfirmasi All In dan catering dari venue. Detail makeup, dekorasi, dokumentasi, serta layanan tambahan mengikuti spesifikasi yang masih perlu dikonfirmasi.',0,'published')
  ON CONFLICT(id) DO UPDATE SET benefits=EXCLUDED.benefits,review_note=EXCLUDED.review_note,status='published';
  UPDATE organizer.package_sections SET review_note='All In dan catering dari venue telah dikonfirmasi owner. Detail layanan lainnya masih perlu dikonfirmasi.'
   WHERE package_id=package_key AND name='Informasi Hotel & Resto';
  n:=0;
  FOR v IN SELECT value FROM jsonb_array_elements(p->'variants') LOOP
   SELECT id INTO venue_key FROM organizer.venues
    WHERE lower(btrim(name))=lower(btrim(v->>'venue')) AND lower(btrim(region))=lower(btrim(v->>'region')) ORDER BY id LIMIT 1;
   venue_key:=coalesce(venue_key,md5('20261123:venue:'||lower(v->>'venue')||':'||(v->>'region'))::uuid);
   INSERT INTO organizer.venues(id,name,region,sort_order) VALUES(venue_key,v->>'venue',v->>'region',n) ON CONFLICT(id) DO NOTHING;
   IF EXISTS(SELECT 1 FROM organizer.package_variants WHERE id=(v->>'id')::uuid AND package_id<>package_key) THEN
    RAISE EXCEPTION 'Harga % sudah direlasikan ke paket lain. Periksa data sebelum melanjutkan.',v->>'name';
   END IF;
   INSERT INTO organizer.package_variants(id,package_id,name,pax,venue_id,price,notes,sort_order,status)
   VALUES((v->>'id')::uuid,package_key,v->>'name',(v->>'pax')::integer,venue_key,(v->>'price')::bigint,
    'Harga total All In. Venue termasuk dan catering disediakan oleh venue.',n,'published')
   ON CONFLICT(id) DO UPDATE SET pax=EXCLUDED.pax,venue_id=EXCLUDED.venue_id,price=EXCLUDED.price,notes=EXCLUDED.notes,status='published';
   n:=n+1;
  END LOOP;
  UPDATE organizer.package_sections SET status='published' WHERE package_id=package_key;
  UPDATE organizer.packages SET status='published' WHERE id=package_key;
 END LOOP;

 -- Revise only the identified Rp9m/Rp8.5m WO offer; distinct planner offers keep their own pricing.
 SELECT id INTO wo_package FROM organizer.packages
 WHERE id='20261109-0002-4000-8000-000000000001'
  OR (price IN (9000000,8500000) AND lower(btrim(name)) IN (
   'wo full day','wo crew full day','wo full day – crew on the day batak',
   'wo full day - crew on the day batak','3m + resepsi adat','3m + resepsi adat - wo crew full day'))
 ORDER BY (id='20261109-0002-4000-8000-000000000001') DESC,id LIMIT 1;
 IF wo_package IS NULL THEN
  INSERT INTO organizer.package_categories(name,has_subcategories,sort_order) VALUES('Adat',true,1) ON CONFLICT DO NOTHING;
  SELECT id,has_subcategories INTO wo_category,wo_uses_children FROM organizer.package_categories WHERE lower(btrim(name))='adat';
  IF wo_uses_children THEN
   INSERT INTO organizer.package_subcategories(category_id,name,sort_order) VALUES(wo_category,'Batak',0) ON CONFLICT DO NOTHING;
   SELECT id INTO wo_child FROM organizer.package_subcategories WHERE category_id=wo_category AND lower(btrim(name))='batak';
  END IF;
  wo_package:='20261109-0002-4000-8000-000000000001';
  INSERT INTO organizer.packages(id,name,category_id,subcategory_id,package_kind,price,price_from,benefits,sort_order,status)
  VALUES(wo_package,'WO Full Day',wo_category,wo_child,'non_venue',8500000,false,wo_benefits,
   (SELECT coalesce(max(sort_order),-1)+1 FROM organizer.packages),'draft');
 END IF;
 UPDATE organizer.packages SET category_id=category_key,subcategory_id=child_key,name='WO Full Day',price=8500000,price_from=false,status='published' WHERE id=wo_package;
 UPDATE organizer.packages SET service_id=(SELECT id FROM organizer.services WHERE slug='crew-on-the-day-batak' OR lower(btrim(title))='wo full day' ORDER BY (slug='crew-on-the-day-batak') DESC,id LIMIT 1) WHERE id=wo_package AND service_id IS NULL;
 UPDATE organizer.package_variants SET price=8500000,status='published' WHERE package_id=wo_package AND venue_id IS NULL AND price IN (8500000,9000000);
 INSERT INTO organizer.package_sections(id,package_id,name,benefits,sort_order,status)
 VALUES(md5('wo-full-day-confirmed:'||wo_package::text)::uuid,wo_package,'Cakupan WO Full Day',wo_benefits,0,'published')
 ON CONFLICT(id) DO UPDATE SET benefits=EXCLUDED.benefits,status='published';
 UPDATE organizer.package_categories SET is_active=true WHERE id=(SELECT category_id FROM organizer.packages WHERE id=wo_package);
 UPDATE organizer.package_subcategories SET is_active=true WHERE id=(SELECT subcategory_id FROM organizer.packages WHERE id=wo_package);
 UPDATE organizer.services SET title='WO Full Day' WHERE id=(SELECT service_id FROM organizer.packages WHERE id=wo_package)
  AND title IN ('Crew On The Day Batak (Hari H)','WO Crew Full Day','WO Full Day – Crew On The Day Batak');
END $confirm$;
COMMIT;

SELECT p.name,c.name AS category,sc.name AS subcategory,p.package_kind,p.catering_source,p.price,p.status,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.status='published') AS pilihan_harga
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
LEFT JOIN organizer.package_subcategories sc ON sc.id=p.subcategory_id WHERE p.name IN ('Hotel & Resto 100 pax','Hotel & Resto 200 pax','Hotel & Resto 300 pax','WO Full Day')
ORDER BY p.name,p.id;
