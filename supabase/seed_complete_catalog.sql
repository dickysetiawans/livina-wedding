-- Apply after 202611230001_complete_package_catalog.sql.
-- All records start as drafts. Stable IDs preserve admin edits on reruns.
-- Photos are intentionally empty for the administrator to upload.
BEGIN;
SELECT pg_catalog.pg_advisory_xact_lock(170026,5);
DO $seed$
DECLARE catalog jsonb := $catalog$[
  {
    "id": "5eb6b381-598a-5f33-8e62-d6b2cfc91501",
    "name": "Bronze Non Venue",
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
        ],
        "review_note": "Periksa ejaan akun vendor sebelum dijadikan tautan. Hubungan vendor dengan setiap keluarga paket mengikuti katalog bersama dan perlu ditinjau. Screenshot 2026-11-23 093054 Tim vendor mengikuti halaman 093255 dan 093306. Foto dan portofolio diunggah oleh admin."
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
        ],
        "review_note": ""
      },
      {
        "id": "6c74893f-1858-5464-bbe5-936f017db975",
        "name": "Dokumentasi",
        "benefits": [
          "Unlimited shoot",
          "All file editing",
          "Video cinematic sosmed",
          "Album kolase"
        ],
        "review_note": ""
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
        ],
        "review_note": ""
      },
      {
        "id": "81b8a84a-ea68-54d9-8b72-00bfa1e5f1dd",
        "name": "Dessert 50%",
        "benefits": [
          "Puding",
          "Buah potong",
          "Softdrink"
        ],
        "review_note": ""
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
        ],
        "review_note": ""
      },
      {
        "id": "c4c6e4f2-2db6-5b1e-9e0c-e4a63c921cbc",
        "name": "Makanan akad (pilih salah satu)",
        "benefits": [
          "Soto ayam",
          "Lontong sayur"
        ],
        "review_note": ""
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
        ],
        "review_note": ""
      },
      {
        "id": "d8c4a6a1-f08a-5654-840d-9e152f470a9c",
        "name": "Ketentuan Non Venue",
        "benefits": [
          "Bebas dipakai dimana saja",
          "Belum termasuk biaya sewa venue & charge2",
          "Seluruh biaya yg berkaitan dg venue ditanggung oleh klien",
          "Konfirmasi ketersediaan slot & booking tanggal langsung dikonfirmasi ke pihak venue OLEH KLIEN",
          "Segala tarikan / biaya lain2 yang ditarik di akhir acara (apabila ada) bukan tanggung jawab vendor",
          "Jam kerja vendor maks 6 jam ((5 jam acara & 1 jam clear up))",
          "Area luar Jakarta dikenakan charge transport"
        ],
        "review_note": ""
      },
      {
        "id": "79feec98-b443-5cc4-ab95-4fecc47a8f47",
        "name": "Mekanisme Booking",
        "benefits": [
          "Booking tanggal DP 25%",
          "Pembayaran 1: DP 25% (saat booking)",
          "Pembayaran 2: 50% maksimal H-30",
          "Pelunasan MAKSIMAL H-14 utk all in include venue & catering",
          "Pelunasan MAKSIMAL H-7 utk wedding package (tanpa venue & catering)",
          "Paket di atas berlaku untuk acara di hari yang sama MAKSIMAL 6 jam acara untuk jam kerja all vendor",
          "BISA MELALUI TRANSFER atau DEALING at GALERI",
          "MoU atau surat perjanjian & Nota Fisik akan dikirimkan maks H+2 via JNE/JNT atau bisa diambil ke galeri",
          "Fitting gaun dijadwalkan SETELAH melunasi pembayaran 50%",
          "Technical Meeting with vendor & Testfood (jika all in package) dilakukan H-20 sampai H-14 sebelum acara (setelah fitting)",
          "Survey lokasi dilakukan oleh tim lapangan, jadwal dikonfirmasi",
          "Jika dalam 7 hr (selambat2nya 6 hr setelah reminder) tidak ada pelunasan, maka konsekuensinya Livina & tim berhak utk tidak hadir pada saat hari H acara berlangsung",
          "TIDAK bisa DOWNGRADE dalam bentuk & alasan apapun. Pembayaran harus sesuai dg paket yg dipesan diawal perjanjian",
          "PEMBATALAN SEPIHAK dari pihak klien = DP HANGUS TOTAL. Apabila telah melakukan cicilan pembayaran, uang yg masuk akan dikembalikan sebesar 25% (DP tidak dihitung), minimal 14 hr kerja TERHITUNG DARI TANGGAL CANCEL"
        ],
        "review_note": "Verifikasi makna pembayaran kedua 50%, tenggat pada teks \"7hr/6hr\", serta dasar pengembalian 25%. Simpan redaksi sumber sampai dikonfirmasi."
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
    "vendors": [
      {
        "id": "c719ad1b-ca63-5f81-ac90-79bda2271c78",
        "name": "Tim Livina - @bysanty_ / @fanny_nazeera_mua",
        "category": "MUA",
        "price": 0,
        "is_included": true,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "2d564753-5ca0-58ac-9262-3888c2ae40b8",
        "name": "@ostivani.mua",
        "category": "MUA",
        "price": 750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "ae66883f-7bc5-5e3c-b77a-a6f17355c103",
        "name": "@mutiagiofani",
        "category": "MUA",
        "price": 1000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "0de8ffc8-1392-5730-9718-1efa31478980",
        "name": "@zadar_makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "68aaf083-d606-545b-8635-a6c3b07ee13d",
        "name": "@bydindadws",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "df667c33-f621-55ad-bb09-05fc6935ed27",
        "name": "@shalis.makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8126b44c-9e54-5683-b348-6826ece1f72d",
        "name": "@makeupbymemey",
        "category": "MUA",
        "price": 1750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "af07bf54-9ab8-544b-b06d-a69497bebc94",
        "name": "@nadkimakeup",
        "category": "MUA",
        "price": 2000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "65a90387-9613-52d4-a95a-7cf6540f8f14",
        "name": "@veronashaq",
        "category": "MUA",
        "price": 2500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "de04fad8-cf76-57ed-807e-7ba9ce174bdc",
        "name": "@zilkamauilzar",
        "category": "MUA",
        "price": 4000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8bd6dfe9-c0b6-50d3-9cea-d22cad97b97f",
        "name": "@prscillas",
        "category": "MUA",
        "price": 5000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "946a830f-dcbd-5c3e-8100-52dbd6f3ad9d",
        "name": "@zubet_weddinggallery",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "513674c7-c45c-5105-82bf-bc955e1b2a22",
        "name": "@Munitfahattire",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "18cab1b1-a83b-574a-8010-71bebc803425",
        "name": "@miccabrides",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "93391de2-b7c4-5088-b1a0-0f0ea6f945ff",
        "name": "@sanggarvioletta",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "9d8acb1f-e7fe-5639-ab57-0f65895485bf",
        "name": "@vessavena (bridal)",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "66fd3bf0-8101-587e-a043-b6f197378e6d",
        "name": "sadira.picture",
        "category": "Dokumentasi",
        "price": 0,
        "is_included": true,
        "notes": ""
      },
      {
        "id": "3ac38e8f-fee4-5a82-82fc-3418b71c9087",
        "name": "as_picture.co",
        "category": "Dokumentasi",
        "price": 1000000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "5609c686-bd27-5fec-9d39-c35402ada14a",
        "name": "kano.pictures",
        "category": "Dokumentasi",
        "price": 2500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "c9451593-7722-56f9-ba64-d73a4af9de7a",
        "name": "clinovic_photography",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "28358a18-2f63-566d-8cf5-1227ffa9966b",
        "name": "kanagrafi",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "ee51a840-89e6-5755-abd1-789107bd095b",
        "name": "osamupictures",
        "category": "Dokumentasi",
        "price": 4000000,
        "is_included": false,
        "notes": ""
      }
    ],
    "price": 59500000
  },
  {
    "id": "eaf0b211-7c64-57b8-85a2-db545fb478fb",
    "name": "Ruby Non Venue",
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
        ],
        "review_note": "Periksa ejaan akun vendor sebelum dijadikan tautan. Hubungan vendor dengan setiap keluarga paket mengikuti katalog bersama dan perlu ditinjau. Screenshot 2026-11-23 093110 Tim vendor mengikuti halaman 093255 dan 093306. Foto dan portofolio diunggah oleh admin."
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
        ],
        "review_note": ""
      },
      {
        "id": "4e094983-a2ba-54e7-91eb-b5ca03628869",
        "name": "Dokumentasi",
        "benefits": [
          "Unlimited shoot",
          "All file editing",
          "Video cinematic sosmed",
          "Album kolase"
        ],
        "review_note": ""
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
        ],
        "review_note": ""
      },
      {
        "id": "6677d32a-7584-5df7-b111-9f85796a32ba",
        "name": "Dessert 50%",
        "benefits": [
          "Puding",
          "Buah potong",
          "Softdrink"
        ],
        "review_note": ""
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
        ],
        "review_note": ""
      },
      {
        "id": "55d5dfa7-8a7a-54a9-a3e4-a96af0276c7f",
        "name": "Makanan akad (pilih salah satu)",
        "benefits": [
          "Soto ayam",
          "Lontong sayur"
        ],
        "review_note": ""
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
        ],
        "review_note": ""
      },
      {
        "id": "27afacee-1389-55f8-932b-96b519c100dc",
        "name": "Ketentuan Non Venue",
        "benefits": [
          "Bebas dipakai dimana saja",
          "Belum termasuk biaya sewa venue & charge2",
          "Seluruh biaya yg berkaitan dg venue ditanggung oleh klien",
          "Konfirmasi ketersediaan slot & booking tanggal langsung dikonfirmasi ke pihak venue OLEH KLIEN",
          "Segala tarikan / biaya lain2 yang ditarik di akhir acara (apabila ada) bukan tanggung jawab vendor",
          "Jam kerja vendor maks 6 jam ((5 jam acara & 1 jam clear up))",
          "Area luar Jakarta dikenakan charge transport"
        ],
        "review_note": ""
      },
      {
        "id": "d3de0127-9b8b-5f5b-bedf-936228ec7dce",
        "name": "Mekanisme Booking",
        "benefits": [
          "Booking tanggal DP 25%",
          "Pembayaran 1: DP 25% (saat booking)",
          "Pembayaran 2: 50% maksimal H-30",
          "Pelunasan MAKSIMAL H-14 utk all in include venue & catering",
          "Pelunasan MAKSIMAL H-7 utk wedding package (tanpa venue & catering)",
          "Paket di atas berlaku untuk acara di hari yang sama MAKSIMAL 6 jam acara untuk jam kerja all vendor",
          "BISA MELALUI TRANSFER atau DEALING at GALERI",
          "MoU atau surat perjanjian & Nota Fisik akan dikirimkan maks H+2 via JNE/JNT atau bisa diambil ke galeri",
          "Fitting gaun dijadwalkan SETELAH melunasi pembayaran 50%",
          "Technical Meeting with vendor & Testfood (jika all in package) dilakukan H-20 sampai H-14 sebelum acara (setelah fitting)",
          "Survey lokasi dilakukan oleh tim lapangan, jadwal dikonfirmasi",
          "Jika dalam 7 hr (selambat2nya 6 hr setelah reminder) tidak ada pelunasan, maka konsekuensinya Livina & tim berhak utk tidak hadir pada saat hari H acara berlangsung",
          "TIDAK bisa DOWNGRADE dalam bentuk & alasan apapun. Pembayaran harus sesuai dg paket yg dipesan diawal perjanjian",
          "PEMBATALAN SEPIHAK dari pihak klien = DP HANGUS TOTAL. Apabila telah melakukan cicilan pembayaran, uang yg masuk akan dikembalikan sebesar 25% (DP tidak dihitung), minimal 14 hr kerja TERHITUNG DARI TANGGAL CANCEL"
        ],
        "review_note": "Verifikasi makna pembayaran kedua 50%, tenggat pada teks \"7hr/6hr\", serta dasar pengembalian 25%. Simpan redaksi sumber sampai dikonfirmasi."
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
      }
    ],
    "vendors": [
      {
        "id": "c719ad1b-ca63-5f81-ac90-79bda2271c78",
        "name": "Tim Livina - @bysanty_ / @fanny_nazeera_mua",
        "category": "MUA",
        "price": 0,
        "is_included": true,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "2d564753-5ca0-58ac-9262-3888c2ae40b8",
        "name": "@ostivani.mua",
        "category": "MUA",
        "price": 750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "ae66883f-7bc5-5e3c-b77a-a6f17355c103",
        "name": "@mutiagiofani",
        "category": "MUA",
        "price": 1000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "0de8ffc8-1392-5730-9718-1efa31478980",
        "name": "@zadar_makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "68aaf083-d606-545b-8635-a6c3b07ee13d",
        "name": "@bydindadws",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "df667c33-f621-55ad-bb09-05fc6935ed27",
        "name": "@shalis.makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8126b44c-9e54-5683-b348-6826ece1f72d",
        "name": "@makeupbymemey",
        "category": "MUA",
        "price": 1750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "af07bf54-9ab8-544b-b06d-a69497bebc94",
        "name": "@nadkimakeup",
        "category": "MUA",
        "price": 2000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "65a90387-9613-52d4-a95a-7cf6540f8f14",
        "name": "@veronashaq",
        "category": "MUA",
        "price": 2500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "de04fad8-cf76-57ed-807e-7ba9ce174bdc",
        "name": "@zilkamauilzar",
        "category": "MUA",
        "price": 4000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8bd6dfe9-c0b6-50d3-9cea-d22cad97b97f",
        "name": "@prscillas",
        "category": "MUA",
        "price": 5000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "946a830f-dcbd-5c3e-8100-52dbd6f3ad9d",
        "name": "@zubet_weddinggallery",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "513674c7-c45c-5105-82bf-bc955e1b2a22",
        "name": "@Munitfahattire",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "18cab1b1-a83b-574a-8010-71bebc803425",
        "name": "@miccabrides",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "93391de2-b7c4-5088-b1a0-0f0ea6f945ff",
        "name": "@sanggarvioletta",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "9d8acb1f-e7fe-5639-ab57-0f65895485bf",
        "name": "@vessavena (bridal)",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "66fd3bf0-8101-587e-a043-b6f197378e6d",
        "name": "sadira.picture",
        "category": "Dokumentasi",
        "price": 0,
        "is_included": true,
        "notes": ""
      },
      {
        "id": "3ac38e8f-fee4-5a82-82fc-3418b71c9087",
        "name": "as_picture.co",
        "category": "Dokumentasi",
        "price": 1000000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "5609c686-bd27-5fec-9d39-c35402ada14a",
        "name": "kano.pictures",
        "category": "Dokumentasi",
        "price": 2500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "c9451593-7722-56f9-ba64-d73a4af9de7a",
        "name": "clinovic_photography",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "28358a18-2f63-566d-8cf5-1227ffa9966b",
        "name": "kanagrafi",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "ee51a840-89e6-5755-abd1-789107bd095b",
        "name": "osamupictures",
        "category": "Dokumentasi",
        "price": 4000000,
        "is_included": false,
        "notes": ""
      }
    ],
    "price": 68500000
  },
  {
    "id": "25c7e9ce-aa99-57fb-b177-f35dc5185cf7",
    "name": "Diamond Non Venue",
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
        ],
        "review_note": "Periksa ejaan akun vendor sebelum dijadikan tautan. Hubungan vendor dengan setiap keluarga paket mengikuti katalog bersama dan perlu ditinjau. Screenshot 2026-11-23 093120 Tim vendor mengikuti halaman 093255 dan 093306. Foto dan portofolio diunggah oleh admin."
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
        ],
        "review_note": "Periksa tulisan asli \"php mapple\" pada screenshot Diamond."
      },
      {
        "id": "31741251-66e4-5ce8-a8f9-58ae4fb16769",
        "name": "Dokumentasi",
        "benefits": [
          "Unlimited shoot",
          "All file editing",
          "Video cinematic sosmed",
          "Album kolase"
        ],
        "review_note": ""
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
        ],
        "review_note": ""
      },
      {
        "id": "cb4df8f6-d296-5777-9df4-439848ec40ca",
        "name": "Dessert 50%",
        "benefits": [
          "Puding potong",
          "Cake mini",
          "Softdrink",
          "Buah potong"
        ],
        "review_note": ""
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
        ],
        "review_note": ""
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
        ],
        "review_note": ""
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
        ],
        "review_note": ""
      },
      {
        "id": "fd525c52-b802-584d-bc88-8a3e9d1e5a10",
        "name": "Ketentuan Non Venue",
        "benefits": [
          "Bebas dipakai dimana saja",
          "Belum termasuk biaya sewa venue & charge2",
          "Seluruh biaya yg berkaitan dg venue ditanggung oleh klien",
          "Konfirmasi ketersediaan slot & booking tanggal langsung dikonfirmasi ke pihak venue OLEH KLIEN",
          "Segala tarikan / biaya lain2 yang ditarik di akhir acara (apabila ada) bukan tanggung jawab vendor",
          "Jam kerja vendor maks 6 jam ((5 jam acara & 1 jam clear up))",
          "Area luar Jakarta dikenakan charge transport"
        ],
        "review_note": ""
      },
      {
        "id": "f5a072bb-9ed9-5210-ba97-2db727328d19",
        "name": "Mekanisme Booking",
        "benefits": [
          "Booking tanggal DP 25%",
          "Pembayaran 1: DP 25% (saat booking)",
          "Pembayaran 2: 50% maksimal H-30",
          "Pelunasan MAKSIMAL H-14 utk all in include venue & catering",
          "Pelunasan MAKSIMAL H-7 utk wedding package (tanpa venue & catering)",
          "Paket di atas berlaku untuk acara di hari yang sama MAKSIMAL 6 jam acara untuk jam kerja all vendor",
          "BISA MELALUI TRANSFER atau DEALING at GALERI",
          "MoU atau surat perjanjian & Nota Fisik akan dikirimkan maks H+2 via JNE/JNT atau bisa diambil ke galeri",
          "Fitting gaun dijadwalkan SETELAH melunasi pembayaran 50%",
          "Technical Meeting with vendor & Testfood (jika all in package) dilakukan H-20 sampai H-14 sebelum acara (setelah fitting)",
          "Survey lokasi dilakukan oleh tim lapangan, jadwal dikonfirmasi",
          "Jika dalam 7 hr (selambat2nya 6 hr setelah reminder) tidak ada pelunasan, maka konsekuensinya Livina & tim berhak utk tidak hadir pada saat hari H acara berlangsung",
          "TIDAK bisa DOWNGRADE dalam bentuk & alasan apapun. Pembayaran harus sesuai dg paket yg dipesan diawal perjanjian",
          "PEMBATALAN SEPIHAK dari pihak klien = DP HANGUS TOTAL. Apabila telah melakukan cicilan pembayaran, uang yg masuk akan dikembalikan sebesar 25% (DP tidak dihitung), minimal 14 hr kerja TERHITUNG DARI TANGGAL CANCEL"
        ],
        "review_note": "Verifikasi makna pembayaran kedua 50%, tenggat pada teks \"7hr/6hr\", serta dasar pengembalian 25%. Simpan redaksi sumber sampai dikonfirmasi."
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
      }
    ],
    "vendors": [
      {
        "id": "c719ad1b-ca63-5f81-ac90-79bda2271c78",
        "name": "Tim Livina - @bysanty_ / @fanny_nazeera_mua",
        "category": "MUA",
        "price": 0,
        "is_included": true,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "2d564753-5ca0-58ac-9262-3888c2ae40b8",
        "name": "@ostivani.mua",
        "category": "MUA",
        "price": 750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "ae66883f-7bc5-5e3c-b77a-a6f17355c103",
        "name": "@mutiagiofani",
        "category": "MUA",
        "price": 1000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "0de8ffc8-1392-5730-9718-1efa31478980",
        "name": "@zadar_makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "68aaf083-d606-545b-8635-a6c3b07ee13d",
        "name": "@bydindadws",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "df667c33-f621-55ad-bb09-05fc6935ed27",
        "name": "@shalis.makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8126b44c-9e54-5683-b348-6826ece1f72d",
        "name": "@makeupbymemey",
        "category": "MUA",
        "price": 1750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "af07bf54-9ab8-544b-b06d-a69497bebc94",
        "name": "@nadkimakeup",
        "category": "MUA",
        "price": 2000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "65a90387-9613-52d4-a95a-7cf6540f8f14",
        "name": "@veronashaq",
        "category": "MUA",
        "price": 2500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "de04fad8-cf76-57ed-807e-7ba9ce174bdc",
        "name": "@zilkamauilzar",
        "category": "MUA",
        "price": 4000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8bd6dfe9-c0b6-50d3-9cea-d22cad97b97f",
        "name": "@prscillas",
        "category": "MUA",
        "price": 5000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "946a830f-dcbd-5c3e-8100-52dbd6f3ad9d",
        "name": "@zubet_weddinggallery",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "513674c7-c45c-5105-82bf-bc955e1b2a22",
        "name": "@Munitfahattire",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "18cab1b1-a83b-574a-8010-71bebc803425",
        "name": "@miccabrides",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "93391de2-b7c4-5088-b1a0-0f0ea6f945ff",
        "name": "@sanggarvioletta",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "9d8acb1f-e7fe-5639-ab57-0f65895485bf",
        "name": "@vessavena (bridal)",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "66fd3bf0-8101-587e-a043-b6f197378e6d",
        "name": "sadira.picture",
        "category": "Dokumentasi",
        "price": 0,
        "is_included": true,
        "notes": ""
      },
      {
        "id": "3ac38e8f-fee4-5a82-82fc-3418b71c9087",
        "name": "as_picture.co",
        "category": "Dokumentasi",
        "price": 1000000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "5609c686-bd27-5fec-9d39-c35402ada14a",
        "name": "kano.pictures",
        "category": "Dokumentasi",
        "price": 2500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "c9451593-7722-56f9-ba64-d73a4af9de7a",
        "name": "clinovic_photography",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "28358a18-2f63-566d-8cf5-1227ffa9966b",
        "name": "kanagrafi",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "ee51a840-89e6-5755-abd1-789107bd095b",
        "name": "osamupictures",
        "category": "Dokumentasi",
        "price": 4000000,
        "is_included": false,
        "notes": ""
      }
    ],
    "price": 92500000
  },
  {
    "id": "8a40515f-0b0c-5ed9-8901-2b3c28186e30",
    "name": "Hotel & Resto 100 pax",
    "kind": "all_in",
    "source": "093146",
    "sections": [
      {
        "id": "afe4a218-8c73-5650-b10d-e907af588779",
        "name": "Informasi Hotel & Resto",
        "benefits": [
          "Harga mengikuti venue dan jumlah pax pada setiap penawaran.",
          "Kapasitas khusus yang tertulis pada brosur ditampilkan pada masing-masing pilihan."
        ],
        "review_note": "Benefit Hotel & Resto tidak dijabarkan pada screenshot. Nama wilayah mengikuti kelompok pada brosur; Joglo House tertulis Tangsel. Verifikasi sebelum publikasi. Periksa ejaan akun vendor sebelum dijadikan tautan. Hubungan vendor dengan setiap keluarga paket mengikuti katalog bersama dan perlu ditinjau. Screenshot 2026-11-23 093146 Tim vendor mengikuti halaman 093255 dan 093306. Foto dan portofolio diunggah oleh admin."
      },
      {
        "id": "c74260da-677b-583b-b4ec-e6cf3349d42d",
        "name": "Mekanisme Booking",
        "benefits": [
          "Booking tanggal DP 25%",
          "Pembayaran 1: DP 25% (saat booking)",
          "Pembayaran 2: 50% maksimal H-30",
          "Pelunasan MAKSIMAL H-14 utk all in include venue & catering",
          "Pelunasan MAKSIMAL H-7 utk wedding package (tanpa venue & catering)",
          "Paket di atas berlaku untuk acara di hari yang sama MAKSIMAL 6 jam acara untuk jam kerja all vendor",
          "BISA MELALUI TRANSFER atau DEALING at GALERI",
          "MoU atau surat perjanjian & Nota Fisik akan dikirimkan maks H+2 via JNE/JNT atau bisa diambil ke galeri",
          "Fitting gaun dijadwalkan SETELAH melunasi pembayaran 50%",
          "Technical Meeting with vendor & Testfood (jika all in package) dilakukan H-20 sampai H-14 sebelum acara (setelah fitting)",
          "Survey lokasi dilakukan oleh tim lapangan, jadwal dikonfirmasi",
          "Jika dalam 7 hr (selambat2nya 6 hr setelah reminder) tidak ada pelunasan, maka konsekuensinya Livina & tim berhak utk tidak hadir pada saat hari H acara berlangsung",
          "TIDAK bisa DOWNGRADE dalam bentuk & alasan apapun. Pembayaran harus sesuai dg paket yg dipesan diawal perjanjian",
          "PEMBATALAN SEPIHAK dari pihak klien = DP HANGUS TOTAL. Apabila telah melakukan cicilan pembayaran, uang yg masuk akan dikembalikan sebesar 25% (DP tidak dihitung), minimal 14 hr kerja TERHITUNG DARI TANGGAL CANCEL"
        ],
        "review_note": "Verifikasi makna pembayaran kedua 50%, tenggat pada teks \"7hr/6hr\", serta dasar pengembalian 25%. Simpan redaksi sumber sampai dikonfirmasi."
      }
    ],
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
    "vendors": [
      {
        "id": "c719ad1b-ca63-5f81-ac90-79bda2271c78",
        "name": "Tim Livina - @bysanty_ / @fanny_nazeera_mua",
        "category": "MUA",
        "price": 0,
        "is_included": true,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "2d564753-5ca0-58ac-9262-3888c2ae40b8",
        "name": "@ostivani.mua",
        "category": "MUA",
        "price": 750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "ae66883f-7bc5-5e3c-b77a-a6f17355c103",
        "name": "@mutiagiofani",
        "category": "MUA",
        "price": 1000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "0de8ffc8-1392-5730-9718-1efa31478980",
        "name": "@zadar_makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "68aaf083-d606-545b-8635-a6c3b07ee13d",
        "name": "@bydindadws",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "df667c33-f621-55ad-bb09-05fc6935ed27",
        "name": "@shalis.makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8126b44c-9e54-5683-b348-6826ece1f72d",
        "name": "@makeupbymemey",
        "category": "MUA",
        "price": 1750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "af07bf54-9ab8-544b-b06d-a69497bebc94",
        "name": "@nadkimakeup",
        "category": "MUA",
        "price": 2000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "65a90387-9613-52d4-a95a-7cf6540f8f14",
        "name": "@veronashaq",
        "category": "MUA",
        "price": 2500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "de04fad8-cf76-57ed-807e-7ba9ce174bdc",
        "name": "@zilkamauilzar",
        "category": "MUA",
        "price": 4000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8bd6dfe9-c0b6-50d3-9cea-d22cad97b97f",
        "name": "@prscillas",
        "category": "MUA",
        "price": 5000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "946a830f-dcbd-5c3e-8100-52dbd6f3ad9d",
        "name": "@zubet_weddinggallery",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "513674c7-c45c-5105-82bf-bc955e1b2a22",
        "name": "@Munitfahattire",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "18cab1b1-a83b-574a-8010-71bebc803425",
        "name": "@miccabrides",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "93391de2-b7c4-5088-b1a0-0f0ea6f945ff",
        "name": "@sanggarvioletta",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "9d8acb1f-e7fe-5639-ab57-0f65895485bf",
        "name": "@vessavena (bridal)",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "66fd3bf0-8101-587e-a043-b6f197378e6d",
        "name": "sadira.picture",
        "category": "Dokumentasi",
        "price": 0,
        "is_included": true,
        "notes": ""
      },
      {
        "id": "3ac38e8f-fee4-5a82-82fc-3418b71c9087",
        "name": "as_picture.co",
        "category": "Dokumentasi",
        "price": 1000000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "5609c686-bd27-5fec-9d39-c35402ada14a",
        "name": "kano.pictures",
        "category": "Dokumentasi",
        "price": 2500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "c9451593-7722-56f9-ba64-d73a4af9de7a",
        "name": "clinovic_photography",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "28358a18-2f63-566d-8cf5-1227ffa9966b",
        "name": "kanagrafi",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "ee51a840-89e6-5755-abd1-789107bd095b",
        "name": "osamupictures",
        "category": "Dokumentasi",
        "price": 4000000,
        "is_included": false,
        "notes": ""
      }
    ],
    "price": 53750000
  },
  {
    "id": "10e5c735-3a82-5243-bb03-a0c949f7823a",
    "name": "Hotel & Resto 200 pax",
    "kind": "all_in",
    "source": "093155",
    "sections": [
      {
        "id": "fe9efaf5-b12f-5438-9064-0387bc0b97f6",
        "name": "Informasi Hotel & Resto",
        "benefits": [
          "Harga mengikuti venue dan jumlah pax pada setiap penawaran.",
          "Kapasitas khusus yang tertulis pada brosur ditampilkan pada masing-masing pilihan."
        ],
        "review_note": "Benefit Hotel & Resto tidak dijabarkan pada screenshot. Nama wilayah mengikuti kelompok pada brosur; Joglo House tertulis Tangsel. Verifikasi sebelum publikasi. Periksa ejaan akun vendor sebelum dijadikan tautan. Hubungan vendor dengan setiap keluarga paket mengikuti katalog bersama dan perlu ditinjau. Screenshot 2026-11-23 093155 Tim vendor mengikuti halaman 093255 dan 093306. Foto dan portofolio diunggah oleh admin."
      },
      {
        "id": "85a56a8c-c210-55d4-9c7f-f09e1a540372",
        "name": "Mekanisme Booking",
        "benefits": [
          "Booking tanggal DP 25%",
          "Pembayaran 1: DP 25% (saat booking)",
          "Pembayaran 2: 50% maksimal H-30",
          "Pelunasan MAKSIMAL H-14 utk all in include venue & catering",
          "Pelunasan MAKSIMAL H-7 utk wedding package (tanpa venue & catering)",
          "Paket di atas berlaku untuk acara di hari yang sama MAKSIMAL 6 jam acara untuk jam kerja all vendor",
          "BISA MELALUI TRANSFER atau DEALING at GALERI",
          "MoU atau surat perjanjian & Nota Fisik akan dikirimkan maks H+2 via JNE/JNT atau bisa diambil ke galeri",
          "Fitting gaun dijadwalkan SETELAH melunasi pembayaran 50%",
          "Technical Meeting with vendor & Testfood (jika all in package) dilakukan H-20 sampai H-14 sebelum acara (setelah fitting)",
          "Survey lokasi dilakukan oleh tim lapangan, jadwal dikonfirmasi",
          "Jika dalam 7 hr (selambat2nya 6 hr setelah reminder) tidak ada pelunasan, maka konsekuensinya Livina & tim berhak utk tidak hadir pada saat hari H acara berlangsung",
          "TIDAK bisa DOWNGRADE dalam bentuk & alasan apapun. Pembayaran harus sesuai dg paket yg dipesan diawal perjanjian",
          "PEMBATALAN SEPIHAK dari pihak klien = DP HANGUS TOTAL. Apabila telah melakukan cicilan pembayaran, uang yg masuk akan dikembalikan sebesar 25% (DP tidak dihitung), minimal 14 hr kerja TERHITUNG DARI TANGGAL CANCEL"
        ],
        "review_note": "Verifikasi makna pembayaran kedua 50%, tenggat pada teks \"7hr/6hr\", serta dasar pengembalian 25%. Simpan redaksi sumber sampai dikonfirmasi."
      }
    ],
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
    "vendors": [
      {
        "id": "c719ad1b-ca63-5f81-ac90-79bda2271c78",
        "name": "Tim Livina - @bysanty_ / @fanny_nazeera_mua",
        "category": "MUA",
        "price": 0,
        "is_included": true,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "2d564753-5ca0-58ac-9262-3888c2ae40b8",
        "name": "@ostivani.mua",
        "category": "MUA",
        "price": 750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "ae66883f-7bc5-5e3c-b77a-a6f17355c103",
        "name": "@mutiagiofani",
        "category": "MUA",
        "price": 1000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "0de8ffc8-1392-5730-9718-1efa31478980",
        "name": "@zadar_makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "68aaf083-d606-545b-8635-a6c3b07ee13d",
        "name": "@bydindadws",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "df667c33-f621-55ad-bb09-05fc6935ed27",
        "name": "@shalis.makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8126b44c-9e54-5683-b348-6826ece1f72d",
        "name": "@makeupbymemey",
        "category": "MUA",
        "price": 1750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "af07bf54-9ab8-544b-b06d-a69497bebc94",
        "name": "@nadkimakeup",
        "category": "MUA",
        "price": 2000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "65a90387-9613-52d4-a95a-7cf6540f8f14",
        "name": "@veronashaq",
        "category": "MUA",
        "price": 2500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "de04fad8-cf76-57ed-807e-7ba9ce174bdc",
        "name": "@zilkamauilzar",
        "category": "MUA",
        "price": 4000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8bd6dfe9-c0b6-50d3-9cea-d22cad97b97f",
        "name": "@prscillas",
        "category": "MUA",
        "price": 5000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "946a830f-dcbd-5c3e-8100-52dbd6f3ad9d",
        "name": "@zubet_weddinggallery",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "513674c7-c45c-5105-82bf-bc955e1b2a22",
        "name": "@Munitfahattire",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "18cab1b1-a83b-574a-8010-71bebc803425",
        "name": "@miccabrides",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "93391de2-b7c4-5088-b1a0-0f0ea6f945ff",
        "name": "@sanggarvioletta",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "9d8acb1f-e7fe-5639-ab57-0f65895485bf",
        "name": "@vessavena (bridal)",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "66fd3bf0-8101-587e-a043-b6f197378e6d",
        "name": "sadira.picture",
        "category": "Dokumentasi",
        "price": 0,
        "is_included": true,
        "notes": ""
      },
      {
        "id": "3ac38e8f-fee4-5a82-82fc-3418b71c9087",
        "name": "as_picture.co",
        "category": "Dokumentasi",
        "price": 1000000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "5609c686-bd27-5fec-9d39-c35402ada14a",
        "name": "kano.pictures",
        "category": "Dokumentasi",
        "price": 2500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "c9451593-7722-56f9-ba64-d73a4af9de7a",
        "name": "clinovic_photography",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "28358a18-2f63-566d-8cf5-1227ffa9966b",
        "name": "kanagrafi",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "ee51a840-89e6-5755-abd1-789107bd095b",
        "name": "osamupictures",
        "category": "Dokumentasi",
        "price": 4000000,
        "is_included": false,
        "notes": ""
      }
    ],
    "price": 68600000
  },
  {
    "id": "052735fc-53b1-5599-baf3-3fcda0422a9d",
    "name": "Hotel & Resto 300 pax",
    "kind": "all_in",
    "source": "093203",
    "sections": [
      {
        "id": "a8f8857e-bb91-57cb-949a-994d756f6e24",
        "name": "Informasi Hotel & Resto",
        "benefits": [
          "Harga mengikuti venue dan jumlah pax pada setiap penawaran.",
          "Kapasitas khusus yang tertulis pada brosur ditampilkan pada masing-masing pilihan."
        ],
        "review_note": "Benefit Hotel & Resto tidak dijabarkan pada screenshot. Nama wilayah mengikuti kelompok pada brosur; Joglo House tertulis Tangsel. Verifikasi sebelum publikasi. Periksa ejaan akun vendor sebelum dijadikan tautan. Hubungan vendor dengan setiap keluarga paket mengikuti katalog bersama dan perlu ditinjau. Screenshot 2026-11-23 093203 Tim vendor mengikuti halaman 093255 dan 093306. Foto dan portofolio diunggah oleh admin."
      },
      {
        "id": "ba962ea6-5ce2-54b3-a053-bb4a89d83358",
        "name": "Mekanisme Booking",
        "benefits": [
          "Booking tanggal DP 25%",
          "Pembayaran 1: DP 25% (saat booking)",
          "Pembayaran 2: 50% maksimal H-30",
          "Pelunasan MAKSIMAL H-14 utk all in include venue & catering",
          "Pelunasan MAKSIMAL H-7 utk wedding package (tanpa venue & catering)",
          "Paket di atas berlaku untuk acara di hari yang sama MAKSIMAL 6 jam acara untuk jam kerja all vendor",
          "BISA MELALUI TRANSFER atau DEALING at GALERI",
          "MoU atau surat perjanjian & Nota Fisik akan dikirimkan maks H+2 via JNE/JNT atau bisa diambil ke galeri",
          "Fitting gaun dijadwalkan SETELAH melunasi pembayaran 50%",
          "Technical Meeting with vendor & Testfood (jika all in package) dilakukan H-20 sampai H-14 sebelum acara (setelah fitting)",
          "Survey lokasi dilakukan oleh tim lapangan, jadwal dikonfirmasi",
          "Jika dalam 7 hr (selambat2nya 6 hr setelah reminder) tidak ada pelunasan, maka konsekuensinya Livina & tim berhak utk tidak hadir pada saat hari H acara berlangsung",
          "TIDAK bisa DOWNGRADE dalam bentuk & alasan apapun. Pembayaran harus sesuai dg paket yg dipesan diawal perjanjian",
          "PEMBATALAN SEPIHAK dari pihak klien = DP HANGUS TOTAL. Apabila telah melakukan cicilan pembayaran, uang yg masuk akan dikembalikan sebesar 25% (DP tidak dihitung), minimal 14 hr kerja TERHITUNG DARI TANGGAL CANCEL"
        ],
        "review_note": "Verifikasi makna pembayaran kedua 50%, tenggat pada teks \"7hr/6hr\", serta dasar pengembalian 25%. Simpan redaksi sumber sampai dikonfirmasi."
      }
    ],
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
    "vendors": [
      {
        "id": "c719ad1b-ca63-5f81-ac90-79bda2271c78",
        "name": "Tim Livina - @bysanty_ / @fanny_nazeera_mua",
        "category": "MUA",
        "price": 0,
        "is_included": true,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "2d564753-5ca0-58ac-9262-3888c2ae40b8",
        "name": "@ostivani.mua",
        "category": "MUA",
        "price": 750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "ae66883f-7bc5-5e3c-b77a-a6f17355c103",
        "name": "@mutiagiofani",
        "category": "MUA",
        "price": 1000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "0de8ffc8-1392-5730-9718-1efa31478980",
        "name": "@zadar_makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "68aaf083-d606-545b-8635-a6c3b07ee13d",
        "name": "@bydindadws",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "df667c33-f621-55ad-bb09-05fc6935ed27",
        "name": "@shalis.makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8126b44c-9e54-5683-b348-6826ece1f72d",
        "name": "@makeupbymemey",
        "category": "MUA",
        "price": 1750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "af07bf54-9ab8-544b-b06d-a69497bebc94",
        "name": "@nadkimakeup",
        "category": "MUA",
        "price": 2000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "65a90387-9613-52d4-a95a-7cf6540f8f14",
        "name": "@veronashaq",
        "category": "MUA",
        "price": 2500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "de04fad8-cf76-57ed-807e-7ba9ce174bdc",
        "name": "@zilkamauilzar",
        "category": "MUA",
        "price": 4000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8bd6dfe9-c0b6-50d3-9cea-d22cad97b97f",
        "name": "@prscillas",
        "category": "MUA",
        "price": 5000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "946a830f-dcbd-5c3e-8100-52dbd6f3ad9d",
        "name": "@zubet_weddinggallery",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "513674c7-c45c-5105-82bf-bc955e1b2a22",
        "name": "@Munitfahattire",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "18cab1b1-a83b-574a-8010-71bebc803425",
        "name": "@miccabrides",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "93391de2-b7c4-5088-b1a0-0f0ea6f945ff",
        "name": "@sanggarvioletta",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "9d8acb1f-e7fe-5639-ab57-0f65895485bf",
        "name": "@vessavena (bridal)",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "66fd3bf0-8101-587e-a043-b6f197378e6d",
        "name": "sadira.picture",
        "category": "Dokumentasi",
        "price": 0,
        "is_included": true,
        "notes": ""
      },
      {
        "id": "3ac38e8f-fee4-5a82-82fc-3418b71c9087",
        "name": "as_picture.co",
        "category": "Dokumentasi",
        "price": 1000000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "5609c686-bd27-5fec-9d39-c35402ada14a",
        "name": "kano.pictures",
        "category": "Dokumentasi",
        "price": 2500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "c9451593-7722-56f9-ba64-d73a4af9de7a",
        "name": "clinovic_photography",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "28358a18-2f63-566d-8cf5-1227ffa9966b",
        "name": "kanagrafi",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "ee51a840-89e6-5755-abd1-789107bd095b",
        "name": "osamupictures",
        "category": "Dokumentasi",
        "price": 4000000,
        "is_included": false,
        "notes": ""
      }
    ],
    "price": 80000000
  },
  {
    "id": "cbd83d50-b677-5e12-9f90-92df140e4b25",
    "name": "All In Package Ruby",
    "kind": "all_in",
    "source": "093213,093220,093227",
    "sections": [
      {
        "id": "361c29cf-487a-5856-969f-4d71cdc44df5",
        "name": "Termasuk paket",
        "benefits": [
          "Sewa Venue",
          "Catering & stall",
          "MUA & Attire",
          "Decoration",
          "Foto & Video",
          "MC & WO",
          "Entertainment"
        ],
        "review_note": "Hubungan rincian benefit dengan Ruby Non Venue perlu dikonfirmasi. Periksa ejaan akun vendor sebelum dijadikan tautan. Hubungan vendor dengan setiap keluarga paket mengikuti katalog bersama dan perlu ditinjau. Screenshot 2026-11-23 093213,093220,093227 Tim vendor mengikuti halaman 093255 dan 093306. Foto dan portofolio diunggah oleh admin."
      },
      {
        "id": "4478f45b-3882-5463-afcf-67af53df5050",
        "name": "Notes",
        "benefits": [
          "BERSIH .. tidak ada biaya lain2",
          "Jam kerja vendor 6 jam ((5 jam acara + 1 jam clear up))"
        ],
        "review_note": ""
      },
      {
        "id": "ce068f0d-728b-521b-a91d-722561df80c1",
        "name": "Mekanisme Booking",
        "benefits": [
          "Booking tanggal DP 25%",
          "Pembayaran 1: DP 25% (saat booking)",
          "Pembayaran 2: 50% maksimal H-30",
          "Pelunasan MAKSIMAL H-14 utk all in include venue & catering",
          "Pelunasan MAKSIMAL H-7 utk wedding package (tanpa venue & catering)",
          "Paket di atas berlaku untuk acara di hari yang sama MAKSIMAL 6 jam acara untuk jam kerja all vendor",
          "BISA MELALUI TRANSFER atau DEALING at GALERI",
          "MoU atau surat perjanjian & Nota Fisik akan dikirimkan maks H+2 via JNE/JNT atau bisa diambil ke galeri",
          "Fitting gaun dijadwalkan SETELAH melunasi pembayaran 50%",
          "Technical Meeting with vendor & Testfood (jika all in package) dilakukan H-20 sampai H-14 sebelum acara (setelah fitting)",
          "Survey lokasi dilakukan oleh tim lapangan, jadwal dikonfirmasi",
          "Jika dalam 7 hr (selambat2nya 6 hr setelah reminder) tidak ada pelunasan, maka konsekuensinya Livina & tim berhak utk tidak hadir pada saat hari H acara berlangsung",
          "TIDAK bisa DOWNGRADE dalam bentuk & alasan apapun. Pembayaran harus sesuai dg paket yg dipesan diawal perjanjian",
          "PEMBATALAN SEPIHAK dari pihak klien = DP HANGUS TOTAL. Apabila telah melakukan cicilan pembayaran, uang yg masuk akan dikembalikan sebesar 25% (DP tidak dihitung), minimal 14 hr kerja TERHITUNG DARI TANGGAL CANCEL"
        ],
        "review_note": "Verifikasi makna pembayaran kedua 50%, tenggat pada teks \"7hr/6hr\", serta dasar pengembalian 25%. Simpan redaksi sumber sampai dikonfirmasi."
      }
    ],
    "variants": [
      {
        "name": "GOR jakarta",
        "price": 95500000,
        "pax": 500,
        "region": "Belum dicantumkan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "GOR jakarta",
        "id": "cf72b4f7-fddb-53e5-bbd1-b26354c46590"
      },
      {
        "name": "Aula SMKn 57",
        "price": 95850000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Aula SMKn 57",
        "id": "94620ab6-e738-5fd2-a457-0f0f2c955075"
      },
      {
        "name": "Balai Tetap Setia",
        "price": 129500000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Balai Tetap Setia",
        "id": "3b83e58c-e58e-5850-957a-bcb7ec5e72a5"
      },
      {
        "name": "Masjid Al Huda Tebet",
        "price": 95000000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Masjid Al Huda Tebet",
        "id": "e414a05e-698d-5909-a95d-b2c22c07d399"
      },
      {
        "name": "Sanggar De Batavia",
        "price": 105500000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Sanggar De Batavia",
        "id": "d64f9a68-4604-5226-a105-c401b08bdda6"
      },
      {
        "name": "Kemiri Jagakarsa",
        "price": 97000000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Kemiri Jagakarsa",
        "id": "4f0a2a88-c632-511a-8aad-ba6c543c13c7"
      },
      {
        "name": "Pejaten Terrace",
        "price": 85500000,
        "pax": 300,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Pejaten Terrace",
        "id": "8994236c-b3f6-58ab-bb68-41b00388bc67"
      },
      {
        "name": "Graha Bimasakti",
        "price": 145500000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Graha Bimasakti",
        "id": "badc4299-eff2-54da-a65d-1ebb05778631"
      },
      {
        "name": "Gedung Elnusa",
        "price": 135500000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Gedung Elnusa",
        "id": "2718f714-4fda-524d-90d2-d20408be840c"
      },
      {
        "name": "Griya Patria",
        "price": 108500000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Griya Patria",
        "id": "ee63b9a4-0b46-533c-99f7-d81b48d071c0"
      },
      {
        "name": "Gd Lemigas",
        "price": 115000000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Gd Lemigas",
        "id": "841cc1cf-7f66-5ae3-877d-b717cb3377fb"
      },
      {
        "name": "Balai Makarti",
        "price": 135000000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Balai Makarti",
        "id": "c1a4c040-011f-5511-961b-4c64b2e98271"
      },
      {
        "name": "Hotel Ambhara",
        "price": 155000000,
        "pax": 500,
        "region": "Jakarta Selatan",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Hotel Ambhara",
        "id": "d5b3f491-5ddb-53a7-b908-3ffca637f672"
      },
      {
        "name": "PelindoTower",
        "price": 117500000,
        "pax": 500,
        "region": "Jakarta Utara & Barat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "PelindoTower",
        "id": "c205687c-2bc5-5cf6-ab0c-a265b0e67ae5"
      },
      {
        "name": "Masjid Al Muchlisin",
        "price": 126500000,
        "pax": 500,
        "region": "Jakarta Utara & Barat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Masjid Al Muchlisin",
        "id": "6351886f-f0bb-58f2-9cfd-18410563c86c"
      },
      {
        "name": "Gd Hankam Slipi",
        "price": 97500000,
        "pax": 500,
        "region": "Jakarta Utara & Barat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Gd Hankam Slipi",
        "id": "e72ba618-08a8-5a06-a22e-03b2851374a3"
      },
      {
        "name": "Gedung Canopus",
        "price": 107500000,
        "pax": 500,
        "region": "Jakarta Utara & Barat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Gedung Canopus",
        "id": "c7378c3e-cbc5-5e4d-8b26-5ddefc13a738"
      },
      {
        "name": "Yaskum Indonesia",
        "price": 99000000,
        "pax": 500,
        "region": "Jakarta Utara & Barat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Yaskum Indonesia",
        "id": "aacaf58e-63be-5c1e-b5c0-3731fcc5be53"
      },
      {
        "name": "Kartika Zeni",
        "price": 108500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Kartika Zeni",
        "id": "6496e620-f3b2-5713-bbdc-4ebb48260e2f"
      },
      {
        "name": "Sebasa Polri",
        "price": 99000000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Sebasa Polri",
        "id": "f6d6a9ef-25c5-550d-a856-c668b3303870"
      },
      {
        "name": "Sanggita Polri",
        "price": 99000000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Sanggita Polri",
        "id": "08c9e6cc-f43a-5d43-bca1-c00456845f14"
      },
      {
        "name": "SDELOG polri",
        "price": 139500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "SDELOG polri",
        "id": "1e764508-7751-5661-b92b-f880b33ac36f"
      },
      {
        "name": "Luxury INN",
        "price": 135500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Luxury INN",
        "id": "07a4d9c2-84f2-5fa3-9ed6-09738e60de98"
      },
      {
        "name": "Bea Cukai (Gedung Merauke)",
        "price": 175000000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Bea Cukai (Gedung Merauke)",
        "id": "d5d044fd-906c-507d-ad5b-b5133a8f0730"
      },
      {
        "name": "Bea Cukai (Gedung Sabang)",
        "price": 98750000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Bea Cukai (Gedung Sabang)",
        "id": "be74a965-4687-5e4c-a16a-04e24b092f39"
      },
      {
        "name": "Masjid Salman Al Farisi",
        "price": 99500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Masjid Salman Al Farisi",
        "id": "cb60c70e-2545-5b73-a357-6ba55c3233f6"
      },
      {
        "name": "Masjid Shodri Asshidiq",
        "price": 105500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Masjid Shodri Asshidiq",
        "id": "8bba86ac-9070-5723-8c0d-d8611972f9cd"
      },
      {
        "name": "Asrama Haji Pondok Gede",
        "price": 109500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Asrama Haji Pondok Gede",
        "id": "6ee6c7e8-e4d8-505a-ab92-a60f40d1a363"
      },
      {
        "name": "Gedung Sasana Modern",
        "price": 135500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Gedung Sasana Modern",
        "id": "c75b6006-4cc0-5aa8-ba9b-6bdaec5a83da"
      },
      {
        "name": "JGC Clubhouse",
        "price": 139500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "JGC Clubhouse",
        "id": "f747cf4c-134d-5720-8006-2ecbf216e8f6"
      },
      {
        "name": "Puspa Pesona",
        "price": 118500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Puspa Pesona",
        "id": "5a154371-6757-526f-bb9c-c89fd22789ba"
      },
      {
        "name": "Masjid Baitusshidqi Aula PKP",
        "price": 97500000,
        "pax": 500,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Masjid Baitusshidqi Aula PKP",
        "id": "4a77ddab-7998-5011-a7ab-5f096eb7af4b"
      },
      {
        "name": "Al Fareeda",
        "price": 79500000,
        "pax": 300,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Al Fareeda",
        "id": "95d9acaf-a655-51ce-9b24-de8a0c9b4c9e"
      },
      {
        "name": "Roemah Polonia",
        "price": 77000000,
        "pax": 300,
        "region": "Jakarta Timur",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Roemah Polonia",
        "id": "42092b79-2de3-5972-98fe-c0a2e264feb2"
      },
      {
        "name": "Perpusnas Salemba",
        "price": 112500000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Perpusnas Salemba",
        "id": "b7a3b794-dea4-5c48-bc5d-c4727126ead1"
      },
      {
        "name": "Masjid UI Salemba",
        "price": 98500000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Masjid UI Salemba",
        "id": "875cc5a3-e3f0-5a4d-b17e-0fe87504de38"
      },
      {
        "name": "Hotel Kutaraja",
        "price": 97850000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Hotel Kutaraja",
        "id": "9c3b03eb-bcce-5a82-985e-cc4745412fe3"
      },
      {
        "name": "Hotel Puri Mega",
        "price": 97850000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Hotel Puri Mega",
        "id": "57c2b232-5084-570e-8245-4bafdf7dedd3"
      },
      {
        "name": "Sinergi Hall",
        "price": 105500000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Sinergi Hall",
        "id": "0b9a14d2-0c99-5be9-ae0b-c5ca61412f2f"
      },
      {
        "name": "Graha Marinir",
        "price": 122000000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Graha Marinir",
        "id": "01fe2831-a92c-5f2f-870c-41091c06a5fb"
      },
      {
        "name": "IS Plaza",
        "price": 127500000,
        "pax": 500,
        "region": "Jakarta Pusat",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "IS Plaza",
        "id": "836b4df9-e777-5dc7-b99f-1e25f04a58e1"
      },
      {
        "name": "Kemang Pratama",
        "price": 117500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Kemang Pratama",
        "id": "6361b957-b004-5d00-a23a-54df118fa3d6"
      },
      {
        "name": "Masjid Nurani Kranji",
        "price": 96500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Masjid Nurani Kranji",
        "id": "ae3daec2-4707-55a9-89a6-6bfc21b31e45"
      },
      {
        "name": "Jambur Djawata",
        "price": 122500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Jambur Djawata",
        "id": "0ff569db-db92-57eb-94a8-80ff8aeeb344"
      },
      {
        "name": "Rhema Convention",
        "price": 115500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Rhema Convention",
        "id": "791c43c8-60ef-590b-923e-c8dd1a06794b"
      },
      {
        "name": "Islamic Center",
        "price": 114500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Islamic Center",
        "id": "7363aa22-7c7f-5dd6-9936-44e35959219e"
      },
      {
        "name": "Depsos Bekasi",
        "price": 102500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Depsos Bekasi",
        "id": "a1cb61aa-105c-52e4-8ca9-981e8f1d79fa"
      },
      {
        "name": "Gedung PUPR",
        "price": 97500000,
        "pax": 500,
        "region": "Bekasi",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Gedung PUPR",
        "id": "46404615-6628-59a1-935a-d44a784ffa7a"
      },
      {
        "name": "Felfest UI",
        "price": 183500000,
        "pax": 500,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Felfest UI",
        "id": "252cebcf-7bd3-5e6a-8e05-02a378949dc6"
      },
      {
        "name": "Radiant Center",
        "price": 115500000,
        "pax": 500,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Radiant Center",
        "id": "2f2426a4-1aa9-5cce-b77a-1c5335bacd13"
      },
      {
        "name": "Taman Hummus",
        "price": 102500000,
        "pax": 500,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Taman Hummus",
        "id": "9a72173a-fcf7-59fa-a821-4d03ef490e44"
      },
      {
        "name": "Calathea Lutea",
        "price": 146000000,
        "pax": 300,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Calathea Lutea",
        "id": "ffe19b03-98cb-5237-b43d-e11011034604"
      },
      {
        "name": "Heartline Karawaci",
        "price": 103500000,
        "pax": 500,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Heartline Karawaci",
        "id": "64f8743c-6db2-58a6-a860-21a48650ecac"
      },
      {
        "name": "Bata Merah",
        "price": 103850000,
        "pax": 500,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Bata Merah",
        "id": "ebeeb129-4f29-5e9e-97a1-cac6d5c460f7"
      },
      {
        "name": "Derich Garden",
        "price": 77750000,
        "pax": 300,
        "region": "Depok, Tangerang & Tangsel",
        "notes": "All In Ruby - kelompok 500 pax",
        "venue": "Derich Garden",
        "id": "9551ed7d-1bdc-5d5f-bac7-8ba5728d4783"
      }
    ],
    "vendors": [
      {
        "id": "c719ad1b-ca63-5f81-ac90-79bda2271c78",
        "name": "Tim Livina - @bysanty_ / @fanny_nazeera_mua",
        "category": "MUA",
        "price": 0,
        "is_included": true,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "2d564753-5ca0-58ac-9262-3888c2ae40b8",
        "name": "@ostivani.mua",
        "category": "MUA",
        "price": 750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "ae66883f-7bc5-5e3c-b77a-a6f17355c103",
        "name": "@mutiagiofani",
        "category": "MUA",
        "price": 1000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "0de8ffc8-1392-5730-9718-1efa31478980",
        "name": "@zadar_makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "68aaf083-d606-545b-8635-a6c3b07ee13d",
        "name": "@bydindadws",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "df667c33-f621-55ad-bb09-05fc6935ed27",
        "name": "@shalis.makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8126b44c-9e54-5683-b348-6826ece1f72d",
        "name": "@makeupbymemey",
        "category": "MUA",
        "price": 1750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "af07bf54-9ab8-544b-b06d-a69497bebc94",
        "name": "@nadkimakeup",
        "category": "MUA",
        "price": 2000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "65a90387-9613-52d4-a95a-7cf6540f8f14",
        "name": "@veronashaq",
        "category": "MUA",
        "price": 2500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "de04fad8-cf76-57ed-807e-7ba9ce174bdc",
        "name": "@zilkamauilzar",
        "category": "MUA",
        "price": 4000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8bd6dfe9-c0b6-50d3-9cea-d22cad97b97f",
        "name": "@prscillas",
        "category": "MUA",
        "price": 5000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "946a830f-dcbd-5c3e-8100-52dbd6f3ad9d",
        "name": "@zubet_weddinggallery",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "513674c7-c45c-5105-82bf-bc955e1b2a22",
        "name": "@Munitfahattire",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "18cab1b1-a83b-574a-8010-71bebc803425",
        "name": "@miccabrides",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "93391de2-b7c4-5088-b1a0-0f0ea6f945ff",
        "name": "@sanggarvioletta",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "9d8acb1f-e7fe-5639-ab57-0f65895485bf",
        "name": "@vessavena (bridal)",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "66fd3bf0-8101-587e-a043-b6f197378e6d",
        "name": "sadira.picture",
        "category": "Dokumentasi",
        "price": 0,
        "is_included": true,
        "notes": ""
      },
      {
        "id": "3ac38e8f-fee4-5a82-82fc-3418b71c9087",
        "name": "as_picture.co",
        "category": "Dokumentasi",
        "price": 1000000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "5609c686-bd27-5fec-9d39-c35402ada14a",
        "name": "kano.pictures",
        "category": "Dokumentasi",
        "price": 2500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "c9451593-7722-56f9-ba64-d73a4af9de7a",
        "name": "clinovic_photography",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "28358a18-2f63-566d-8cf5-1227ffa9966b",
        "name": "kanagrafi",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "ee51a840-89e6-5755-abd1-789107bd095b",
        "name": "osamupictures",
        "category": "Dokumentasi",
        "price": 4000000,
        "is_included": false,
        "notes": ""
      }
    ],
    "price": 77000000
  },
  {
    "id": "0e3db796-d647-5396-8ad9-61368a4fb4a9",
    "name": "Diamond Gedung Premium",
    "kind": "all_in",
    "source": "093246",
    "sections": [
      {
        "id": "ba469959-5840-5541-9edd-e44b1c86bd51",
        "name": "Notes",
        "benefits": [
          "BERSIH .. tidak ada biaya lain2",
          "Jam kerja vendor 6 jam ((5 jam acara + 1 jam clear up))"
        ],
        "review_note": "Jumlah pax dan detail benefit Gedung Premium perlu dikonfirmasi. Pax 0 menandakan belum dicantumkan. Periksa ejaan akun vendor sebelum dijadikan tautan. Hubungan vendor dengan setiap keluarga paket mengikuti katalog bersama dan perlu ditinjau. Screenshot 2026-11-23 093246 Tim vendor mengikuti halaman 093255 dan 093306. Foto dan portofolio diunggah oleh admin."
      },
      {
        "id": "d9fbd296-6bcb-5551-92a0-45589205f2f1",
        "name": "Mekanisme Booking",
        "benefits": [
          "Booking tanggal DP 25%",
          "Pembayaran 1: DP 25% (saat booking)",
          "Pembayaran 2: 50% maksimal H-30",
          "Pelunasan MAKSIMAL H-14 utk all in include venue & catering",
          "Pelunasan MAKSIMAL H-7 utk wedding package (tanpa venue & catering)",
          "Paket di atas berlaku untuk acara di hari yang sama MAKSIMAL 6 jam acara untuk jam kerja all vendor",
          "BISA MELALUI TRANSFER atau DEALING at GALERI",
          "MoU atau surat perjanjian & Nota Fisik akan dikirimkan maks H+2 via JNE/JNT atau bisa diambil ke galeri",
          "Fitting gaun dijadwalkan SETELAH melunasi pembayaran 50%",
          "Technical Meeting with vendor & Testfood (jika all in package) dilakukan H-20 sampai H-14 sebelum acara (setelah fitting)",
          "Survey lokasi dilakukan oleh tim lapangan, jadwal dikonfirmasi",
          "Jika dalam 7 hr (selambat2nya 6 hr setelah reminder) tidak ada pelunasan, maka konsekuensinya Livina & tim berhak utk tidak hadir pada saat hari H acara berlangsung",
          "TIDAK bisa DOWNGRADE dalam bentuk & alasan apapun. Pembayaran harus sesuai dg paket yg dipesan diawal perjanjian",
          "PEMBATALAN SEPIHAK dari pihak klien = DP HANGUS TOTAL. Apabila telah melakukan cicilan pembayaran, uang yg masuk akan dikembalikan sebesar 25% (DP tidak dihitung), minimal 14 hr kerja TERHITUNG DARI TANGGAL CANCEL"
        ],
        "review_note": "Verifikasi makna pembayaran kedua 50%, tenggat pada teks \"7hr/6hr\", serta dasar pengembalian 25%. Simpan redaksi sumber sampai dikonfirmasi."
      }
    ],
    "variants": [
      {
        "name": "Beacukai (Merauke)",
        "price": 175000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Beacukai (Merauke)",
        "id": "f4eedce7-a903-5243-9edc-290cf460c1c2"
      },
      {
        "name": "K-Link Tower",
        "price": 225000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "K-Link Tower",
        "id": "11eb662d-2483-50f0-9f25-209c4692f78d"
      },
      {
        "name": "Hotel Ambhara (Grand Ballroom)",
        "price": 183000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Hotel Ambhara (Grand Ballroom)",
        "id": "65aefe5f-b17c-516e-a344-bdd7f3bf9c76"
      },
      {
        "name": "Nyi Ageng Serang",
        "price": 135000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Nyi Ageng Serang",
        "id": "d73e1fa4-9a9c-5116-8e6b-9d25fee60758"
      },
      {
        "name": "Gd Lemigas",
        "price": 133500000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Gd Lemigas",
        "id": "df54af4e-a310-5fb3-801a-f1d4053dd61b"
      },
      {
        "name": "Nuwansa BRIN",
        "price": 189000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Nuwansa BRIN",
        "id": "298dfe14-4051-526f-873e-8c5b00e2223d"
      },
      {
        "name": "Sasana Modern",
        "price": 139500000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Sasana Modern",
        "id": "774e5f34-8765-5ca3-9e32-d09ca106e21c"
      },
      {
        "name": "Calathea Lutea",
        "price": 141000000,
        "pax": 300,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Calathea Lutea",
        "id": "0d583da1-3de0-5deb-9fcb-a50df2d9ccf2"
      },
      {
        "name": "Aula Buya Hamka",
        "price": 142000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Aula Buya Hamka",
        "id": "d5420a6b-ca55-5a0a-bed0-3a004379d4f1"
      },
      {
        "name": "Auditorium Deptan",
        "price": 220000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Auditorium Deptan",
        "id": "e543a696-e4ad-5f43-814e-c3d750551ccc"
      },
      {
        "name": "Graha Marinir",
        "price": 135000000,
        "pax": 0,
        "region": "Gedung Premium",
        "notes": "Jumlah pax belum tertulis, kecuali Calathea Lutea (300 pax)",
        "venue": "Graha Marinir",
        "id": "2d4a384f-2d90-552d-886d-d3a8f6d6ea95"
      }
    ],
    "vendors": [
      {
        "id": "c719ad1b-ca63-5f81-ac90-79bda2271c78",
        "name": "Tim Livina - @bysanty_ / @fanny_nazeera_mua",
        "category": "MUA",
        "price": 0,
        "is_included": true,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "2d564753-5ca0-58ac-9262-3888c2ae40b8",
        "name": "@ostivani.mua",
        "category": "MUA",
        "price": 750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "ae66883f-7bc5-5e3c-b77a-a6f17355c103",
        "name": "@mutiagiofani",
        "category": "MUA",
        "price": 1000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "0de8ffc8-1392-5730-9718-1efa31478980",
        "name": "@zadar_makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "68aaf083-d606-545b-8635-a6c3b07ee13d",
        "name": "@bydindadws",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "df667c33-f621-55ad-bb09-05fc6935ed27",
        "name": "@shalis.makeup",
        "category": "MUA",
        "price": 1500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8126b44c-9e54-5683-b348-6826ece1f72d",
        "name": "@makeupbymemey",
        "category": "MUA",
        "price": 1750000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "af07bf54-9ab8-544b-b06d-a69497bebc94",
        "name": "@nadkimakeup",
        "category": "MUA",
        "price": 2000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "65a90387-9613-52d4-a95a-7cf6540f8f14",
        "name": "@veronashaq",
        "category": "MUA",
        "price": 2500000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "de04fad8-cf76-57ed-807e-7ba9ce174bdc",
        "name": "@zilkamauilzar",
        "category": "MUA",
        "price": 4000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "8bd6dfe9-c0b6-50d3-9cea-d22cad97b97f",
        "name": "@prscillas",
        "category": "MUA",
        "price": 5000000,
        "is_included": false,
        "notes": "Hanya utk CPW"
      },
      {
        "id": "946a830f-dcbd-5c3e-8100-52dbd6f3ad9d",
        "name": "@zubet_weddinggallery",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "513674c7-c45c-5105-82bf-bc955e1b2a22",
        "name": "@Munitfahattire",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "18cab1b1-a83b-574a-8010-71bebc803425",
        "name": "@miccabrides",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "93391de2-b7c4-5088-b1a0-0f0ea6f945ff",
        "name": "@sanggarvioletta",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "9d8acb1f-e7fe-5639-ab57-0f65895485bf",
        "name": "@vessavena (bridal)",
        "category": "Attire",
        "price": 0,
        "is_included": true,
        "notes": "Di luar upgrade kategori khusus & aksesoris adat"
      },
      {
        "id": "66fd3bf0-8101-587e-a043-b6f197378e6d",
        "name": "sadira.picture",
        "category": "Dokumentasi",
        "price": 0,
        "is_included": true,
        "notes": ""
      },
      {
        "id": "3ac38e8f-fee4-5a82-82fc-3418b71c9087",
        "name": "as_picture.co",
        "category": "Dokumentasi",
        "price": 1000000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "5609c686-bd27-5fec-9d39-c35402ada14a",
        "name": "kano.pictures",
        "category": "Dokumentasi",
        "price": 2500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "c9451593-7722-56f9-ba64-d73a4af9de7a",
        "name": "clinovic_photography",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "28358a18-2f63-566d-8cf5-1227ffa9966b",
        "name": "kanagrafi",
        "category": "Dokumentasi",
        "price": 3500000,
        "is_included": false,
        "notes": ""
      },
      {
        "id": "ee51a840-89e6-5755-abd1-789107bd095b",
        "name": "osamupictures",
        "category": "Dokumentasi",
        "price": 4000000,
        "is_included": false,
        "notes": ""
      }
    ],
    "price": 133500000
  }
]$catalog$::jsonb;
 p jsonb; s jsonb; v jsonb; vendor jsonb; cat_id uuid; child_id uuid; venue_key uuid; i integer; actual_package uuid;
BEGIN
 INSERT INTO organizer.package_categories(name,has_subcategories,sort_order) VALUES('Nasional',false,0) ON CONFLICT DO NOTHING;
 SELECT id INTO STRICT cat_id FROM organizer.package_categories WHERE lower(btrim(name))='nasional';
 IF (SELECT has_subcategories FROM organizer.package_categories WHERE id=cat_id) THEN
 INSERT INTO organizer.package_subcategories(category_id,name,sort_order) VALUES(cat_id,'Katalog Wedding',0) ON CONFLICT DO NOTHING;
 SELECT id INTO child_id FROM organizer.package_subcategories WHERE category_id=cat_id AND lower(btrim(name))='katalog wedding';
 END IF;
 FOR p IN SELECT value FROM jsonb_array_elements(catalog) LOOP
 INSERT INTO organizer.packages(id,name,category_id,subcategory_id,package_kind,price,price_from,benefits,status,sort_order)
 VALUES((p->>'id')::uuid,p->>'name',cat_id,child_id,p->>'kind',(p->>'price')::bigint,true,
 (SELECT jsonb_agg(x->>'name') FROM jsonb_array_elements(p->'sections') x WHERE x->>'name' NOT IN ('Mekanisme Booking','Ketentuan Non Venue')),'draft',100+(SELECT count(*) FROM organizer.packages)) ON CONFLICT(id) DO NOTHING;
 actual_package:=(p->>'id')::uuid;
 i:=0;
 FOR s IN SELECT value FROM jsonb_array_elements(p->'sections') LOOP
 INSERT INTO organizer.package_sections(id,package_id,name,benefits,review_note,sort_order,status)
 VALUES((s->>'id')::uuid,actual_package,s->>'name',s->'benefits',nullif(s->>'review_note',''),i,'draft') ON CONFLICT(id) DO NOTHING;
 i:=i+1;
 END LOOP;
 i:=0;
 FOR v IN SELECT value FROM jsonb_array_elements(p->'variants') LOOP
 venue_key:=NULL;
 IF coalesce(v->>'venue','')<>'' THEN
 venue_key:=md5('20261123:venue:'||lower(v->>'venue')||':'||(v->>'region'))::uuid;
 INSERT INTO organizer.venues(id,name,region,sort_order) VALUES(venue_key,v->>'venue',v->>'region',i) ON CONFLICT(id) DO NOTHING;
 END IF;
 INSERT INTO organizer.package_variants(id,package_id,name,pax,venue_id,price,notes,sort_order,status)
 VALUES((v->>'id')::uuid,actual_package,v->>'name',(v->>'pax')::integer,venue_key,(v->>'price')::bigint,v->>'notes',i,'draft') ON CONFLICT(id) DO NOTHING;
 i:=i+1;
 END LOOP;
 i:=0;
 FOR vendor IN SELECT value FROM jsonb_array_elements(p->'vendors') LOOP
 INSERT INTO organizer.vendors(id,name,vendor_category,description,sort_order)
 VALUES((vendor->>'id')::uuid,vendor->>'name',vendor->>'category',vendor->>'notes',i) ON CONFLICT(id) DO NOTHING;
 INSERT INTO organizer.package_vendors(id,package_id,name,vendor_id,is_included,price,notes,sort_order,status)
 VALUES(md5(actual_package::text||':'||(vendor->>'id'))::uuid,actual_package,vendor->>'name',(vendor->>'id')::uuid,
 (vendor->>'is_included')::boolean,(vendor->>'price')::bigint,vendor->>'notes',i,'draft') ON CONFLICT(id) DO NOTHING;
 i:=i+1;
 END LOOP;
 END LOOP;
END $seed$;
COMMIT;
