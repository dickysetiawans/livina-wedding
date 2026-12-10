-- Standalone Nasional All In Package Ruby 500 Pax: all 55 source venue offers, published.
-- Requires migration 202612070001_package_catering_source.sql.
-- Independent package/section/variant IDs. Does not modify Ruby Non Venue or other packages.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE
 data jsonb := $data${
  "id": "bdf63b31-3624-575c-96ff-e40dbacbc93d",
  "name": "All In Package Ruby 500 Pax",
  "sections": [
    {
      "id": "87fda37c-e566-54ac-8007-96d5ac831ebe",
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
      "id": "ef609fad-5e47-5d66-b282-518ca3c9708a",
      "name": "Dekorasi",
      "benefits": [
        "Backdrop pelaminan maks 8 m",
        "1 set sofa pengantin",
        "minigarden",
        "Setting akad",
        "Standing flower di pelaminan",
        "Hiasan jalan pengantin",
        "gazebo kaki 4",
        "pagar VIP",
        "backdrop entertainment",
        "backdrop penerima tamu",
        "backdrop photo area",
        "pergola/gate",
        "Karpet",
        "Lighting"
      ]
    },
    {
      "id": "15bc3916-8a38-5ce7-8c9e-6b221fe3b70d",
      "name": "Dokumentasi",
      "benefits": [
        "Unlimited shoot",
        "All file editing",
        "Video cinematic sosmed",
        "Album kolase"
      ]
    },
    {
      "id": "cf479752-8e9c-537c-a166-687c147f0a77",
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
      "id": "487142a8-763c-5468-b513-09a4bfc9f8e2",
      "name": "Venue & Catering",
      "benefits": [
        "Sewa venue sudah termasuk dalam harga paket.",
        "Catering & stall sudah termasuk dan disediakan oleh venue yang dipilih.",
        "Menu catering dan stall mengikuti ketentuan venue yang dipilih, bukan menu Catering Ruby Non Venue.",
        "Harga setiap pilihan venue adalah total harga paket All In, tidak ditambahkan dengan harga Ruby Non Venue.",
        "Jumlah pax standar 500. Pejaten Terrace, Al Fareeda, Roemah Polonia, Calathea Lutea, dan Derich Garden menggunakan 300 pax sesuai brosur."
      ]
    },
    {
      "id": "c7cc2950-7722-5717-bac0-5d6b1bb99b1a",
      "name": "Catatan Paket All In",
      "benefits": [
        "BERSIH: tidak ada biaya lain-lain.",
        "Jam kerja vendor 6 jam (5 jam acara + 1 jam clear up)."
      ]
    }
  ],
  "variants": [
    {
      "name": "GOR jakarta",
      "price": 95500000,
      "pax": 500,
      "region": "Belum dicantumkan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "GOR jakarta",
      "id": "4ecbc25b-4bd1-54a7-bb2a-c9ae1aa0cd93"
    },
    {
      "name": "Aula SMKn 57",
      "price": 95850000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Aula SMKn 57",
      "id": "3778df0a-18ca-51a9-9475-542c967dc99f"
    },
    {
      "name": "Balai Tetap Setia",
      "price": 129500000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Balai Tetap Setia",
      "id": "e176f4e5-e03e-5d22-b4cf-d67143ae7855"
    },
    {
      "name": "Masjid Al Huda Tebet",
      "price": 95000000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Masjid Al Huda Tebet",
      "id": "df1eeb0a-e5b1-5e74-95e3-0b8b0a674543"
    },
    {
      "name": "Sanggar De Batavia",
      "price": 105500000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Sanggar De Batavia",
      "id": "07c88ef5-11df-5ee8-9b65-ca9c011d7a4b"
    },
    {
      "name": "Kemiri Jagakarsa",
      "price": 97000000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Kemiri Jagakarsa",
      "id": "a0c6e2c8-7470-5814-a99a-b9e0c4ccf9ea"
    },
    {
      "name": "Pejaten Terrace",
      "price": 85500000,
      "pax": 300,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 300 pax.",
      "venue": "Pejaten Terrace",
      "id": "6210c952-5c53-56b4-9413-d50755d3f244"
    },
    {
      "name": "Graha Bimasakti",
      "price": 145500000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Graha Bimasakti",
      "id": "48b185aa-85fd-53b3-bc7c-0ee7c85e171c"
    },
    {
      "name": "Gedung Elnusa",
      "price": 135500000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Gedung Elnusa",
      "id": "97282628-f9af-524f-8324-b7373214e3f0"
    },
    {
      "name": "Griya Patria",
      "price": 108500000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Griya Patria",
      "id": "3175c8ce-797b-5800-ba41-36ca5528ad7b"
    },
    {
      "name": "Gd Lemigas",
      "price": 115000000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Gd Lemigas",
      "id": "6c915d54-6848-5674-8a22-0464d4ef1055"
    },
    {
      "name": "Balai Makarti",
      "price": 135000000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Balai Makarti",
      "id": "b942446b-5e30-55b2-89e4-090e4a0c9f19"
    },
    {
      "name": "Hotel Ambhara",
      "price": 155000000,
      "pax": 500,
      "region": "Jakarta Selatan",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Hotel Ambhara",
      "id": "78cf3511-2b87-5996-afb1-c6383bef1982"
    },
    {
      "name": "PelindoTower",
      "price": 117500000,
      "pax": 500,
      "region": "Jakarta Utara & Barat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "PelindoTower",
      "id": "7e37f656-c099-5d65-94f2-4d3d959ce40c"
    },
    {
      "name": "Masjid Al Muchlisin",
      "price": 126500000,
      "pax": 500,
      "region": "Jakarta Utara & Barat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Masjid Al Muchlisin",
      "id": "0211edf6-7350-5d2a-accf-e51838a8c474"
    },
    {
      "name": "Gd Hankam Slipi",
      "price": 97500000,
      "pax": 500,
      "region": "Jakarta Utara & Barat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Gd Hankam Slipi",
      "id": "1d71745d-0d4e-5f24-97fe-ccbc20b72c41"
    },
    {
      "name": "Gedung Canopus",
      "price": 107500000,
      "pax": 500,
      "region": "Jakarta Utara & Barat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Gedung Canopus",
      "id": "787f83ea-eb5b-5e69-944f-63474db25483"
    },
    {
      "name": "Yaskum Indonesia",
      "price": 99000000,
      "pax": 500,
      "region": "Jakarta Utara & Barat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Yaskum Indonesia",
      "id": "34a2cc64-9b7e-5a2b-8a1b-dd4660668264"
    },
    {
      "name": "Kartika Zeni",
      "price": 108500000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Kartika Zeni",
      "id": "313a55b3-43bc-53ce-82ab-1aae4284e391"
    },
    {
      "name": "Sebasa Polri",
      "price": 99000000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Sebasa Polri",
      "id": "2ac45daa-032c-5e37-80ed-d9e64f5a6526"
    },
    {
      "name": "Sanggita Polri",
      "price": 99000000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Sanggita Polri",
      "id": "c9b5ea20-f7ea-5c4a-849f-852f88350e20"
    },
    {
      "name": "SDELOG polri",
      "price": 139500000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "SDELOG polri",
      "id": "2b395ed7-525b-553f-8efb-c705c4b4e861"
    },
    {
      "name": "Luxury INN",
      "price": 135500000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Luxury INN",
      "id": "86bba646-5291-5258-97e0-57350fd840b5"
    },
    {
      "name": "Bea Cukai (Gedung Merauke)",
      "price": 175000000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Bea Cukai (Gedung Merauke)",
      "id": "f7e4e209-5d1b-5aa3-b49f-0cc56429e8db"
    },
    {
      "name": "Bea Cukai (Gedung Sabang)",
      "price": 98750000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Bea Cukai (Gedung Sabang)",
      "id": "cce78041-5d66-52fe-a7e7-5243f0039142"
    },
    {
      "name": "Masjid Salman Al Farisi",
      "price": 99500000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Masjid Salman Al Farisi",
      "id": "3fe0f7ae-5a7d-54e1-8625-2db011dbb253"
    },
    {
      "name": "Masjid Shodri Asshidiq",
      "price": 105500000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Masjid Shodri Asshidiq",
      "id": "ec90c383-ebbe-5ae1-b9bd-826ea9325b15"
    },
    {
      "name": "Asrama Haji Pondok Gede",
      "price": 109500000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Asrama Haji Pondok Gede",
      "id": "b0d9e80a-1d62-5a67-80df-994ed5753db9"
    },
    {
      "name": "Gedung Sasana Modern",
      "price": 135500000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Gedung Sasana Modern",
      "id": "a39d21cb-350d-5502-b0c7-475b2b522d0e"
    },
    {
      "name": "JGC Clubhouse",
      "price": 139500000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "JGC Clubhouse",
      "id": "9b37582d-2e59-57b9-82be-b0e584f9b44f"
    },
    {
      "name": "Puspa Pesona",
      "price": 118500000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Puspa Pesona",
      "id": "b9fcc3d7-fb89-524a-9d9b-d53bf1063bcd"
    },
    {
      "name": "Masjid Baitusshidqi Aula PKP",
      "price": 97500000,
      "pax": 500,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Masjid Baitusshidqi Aula PKP",
      "id": "a27ec533-ca27-5588-96e8-17fe66e22d2b"
    },
    {
      "name": "Al Fareeda",
      "price": 79500000,
      "pax": 300,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 300 pax.",
      "venue": "Al Fareeda",
      "id": "fede3925-9d47-5983-8ac8-94a9cc181b80"
    },
    {
      "name": "Roemah Polonia",
      "price": 77000000,
      "pax": 300,
      "region": "Jakarta Timur",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 300 pax.",
      "venue": "Roemah Polonia",
      "id": "c8384e5a-4212-5002-a5d9-753b7574949a"
    },
    {
      "name": "Perpusnas Salemba",
      "price": 112500000,
      "pax": 500,
      "region": "Jakarta Pusat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Perpusnas Salemba",
      "id": "76b6ed61-97f2-530d-be33-426ff468a21e"
    },
    {
      "name": "Masjid UI Salemba",
      "price": 98500000,
      "pax": 500,
      "region": "Jakarta Pusat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Masjid UI Salemba",
      "id": "77c2f210-64fe-5d11-8124-a6496c0dc110"
    },
    {
      "name": "Hotel Kutaraja",
      "price": 97850000,
      "pax": 500,
      "region": "Jakarta Pusat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Hotel Kutaraja",
      "id": "7b5fcc86-6ed3-5f1f-8ce5-b5a62c4c4857"
    },
    {
      "name": "Hotel Puri Mega",
      "price": 97850000,
      "pax": 500,
      "region": "Jakarta Pusat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Hotel Puri Mega",
      "id": "ebafdff6-0d34-57cb-9323-ea52845592e3"
    },
    {
      "name": "Sinergi Hall",
      "price": 105500000,
      "pax": 500,
      "region": "Jakarta Pusat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Sinergi Hall",
      "id": "b375d7cf-11ea-5feb-a465-c4e536a31c1a"
    },
    {
      "name": "Graha Marinir",
      "price": 122000000,
      "pax": 500,
      "region": "Jakarta Pusat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Graha Marinir",
      "id": "29a5031d-d472-594e-9696-da7df206d8fd"
    },
    {
      "name": "IS Plaza",
      "price": 127500000,
      "pax": 500,
      "region": "Jakarta Pusat",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "IS Plaza",
      "id": "f7e9f588-b5fc-5c15-aafd-f07bd19f7298"
    },
    {
      "name": "Kemang Pratama",
      "price": 117500000,
      "pax": 500,
      "region": "Bekasi",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Kemang Pratama",
      "id": "15311e65-c016-5fbf-882e-bdaa0c545638"
    },
    {
      "name": "Masjid Nurani Kranji",
      "price": 96500000,
      "pax": 500,
      "region": "Bekasi",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Masjid Nurani Kranji",
      "id": "6dd1090f-6f86-543d-b47e-a3ac231c4795"
    },
    {
      "name": "Jambur Djawata",
      "price": 122500000,
      "pax": 500,
      "region": "Bekasi",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Jambur Djawata",
      "id": "55c5ec3b-18da-572d-9291-3badd19a976e"
    },
    {
      "name": "Rhema Convention",
      "price": 115500000,
      "pax": 500,
      "region": "Bekasi",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Rhema Convention",
      "id": "8c006a40-b9cb-5402-8987-aa0be5c54adc"
    },
    {
      "name": "Islamic Center",
      "price": 114500000,
      "pax": 500,
      "region": "Bekasi",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Islamic Center",
      "id": "bc6c902d-ac8b-5fd9-9649-ccf8b87446df"
    },
    {
      "name": "Depsos Bekasi",
      "price": 102500000,
      "pax": 500,
      "region": "Bekasi",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Depsos Bekasi",
      "id": "f188bd85-242b-5490-8c54-8048954cef50"
    },
    {
      "name": "Gedung PUPR",
      "price": 97500000,
      "pax": 500,
      "region": "Bekasi",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Gedung PUPR",
      "id": "f5d37710-db38-55f8-8f43-f6f7af12b826"
    },
    {
      "name": "Felfest UI",
      "price": 183500000,
      "pax": 500,
      "region": "Depok, Tangerang & Tangsel",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Felfest UI",
      "id": "9f35aa58-f5e7-5638-8dbf-5f80509e485f"
    },
    {
      "name": "Radiant Center",
      "price": 115500000,
      "pax": 500,
      "region": "Depok, Tangerang & Tangsel",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Radiant Center",
      "id": "3242677f-aea3-5fdf-bbd7-6fed7c10b5ee"
    },
    {
      "name": "Taman Hummus",
      "price": 102500000,
      "pax": 500,
      "region": "Depok, Tangerang & Tangsel",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Taman Hummus",
      "id": "a3fa2789-d780-512b-880a-b547b200d437"
    },
    {
      "name": "Calathea Lutea",
      "price": 146000000,
      "pax": 300,
      "region": "Depok, Tangerang & Tangsel",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 300 pax.",
      "venue": "Calathea Lutea",
      "id": "c6733fd9-f0e4-535d-85c5-a69483e935fb"
    },
    {
      "name": "Heartline Karawaci",
      "price": 103500000,
      "pax": 500,
      "region": "Depok, Tangerang & Tangsel",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Heartline Karawaci",
      "id": "ac024846-54a8-5d42-a81e-8bf3a1585174"
    },
    {
      "name": "Bata Merah",
      "price": 103850000,
      "pax": 500,
      "region": "Depok, Tangerang & Tangsel",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 500 pax.",
      "venue": "Bata Merah",
      "id": "043d31bc-93f4-5632-8b3e-af810fa50ec1"
    },
    {
      "name": "Derich Garden",
      "price": 77750000,
      "pax": 300,
      "region": "Depok, Tangerang & Tangsel",
      "notes": "Harga total All In termasuk venue dan catering & stall dari venue. 300 pax.",
      "venue": "Derich Garden",
      "id": "4e2cf3e2-85bb-54ca-b791-802ae5aa088a"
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
 VALUES(pkg,data->>'name',cat,child,'all_in',77000000,true,'venue',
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

 IF n<>55 THEN RAISE EXCEPTION 'Pilihan venue tidak lengkap.'; END IF;
END $seed$;
COMMIT;
SELECT p.name,c.name AS kategori,s.name AS subkategori,p.status,p.catering_source,
 (SELECT count(*) FROM organizer.package_variants v WHERE v.package_id=p.id AND v.status='published') AS pilihan_venue
FROM organizer.packages p JOIN organizer.package_categories c ON c.id=p.category_id
LEFT JOIN organizer.package_subcategories s ON s.id=p.subcategory_id
WHERE p.id='bdf63b31-3624-575c-96ff-e40dbacbc93d';
