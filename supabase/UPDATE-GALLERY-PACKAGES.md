# Update paket, video, dan galeri

Berlaku untuk `/`, `/style-1`, dan `/style-2`. Perubahan source belum otomatis mengubah Supabase atau Vercel.

## Urutan update

1. Pastikan migration sampai `202612100005_site_identity_settings.sql` sudah diterapkan pada **project Supabase Livina yang sama dengan environment Vercel**. Simpan backup database sebelum update. Jangan jalankan ulang seed katalog: pembaruan ini tidak membutuhkan seed atau menghapus paket.
2. Buka Supabase → SQL Editor. Jalankan **isi file lengkap**, satu per satu, sesuai urutan:

   | Urutan | File | Fungsi |
   |---|---|---|
   | 1 | [202612100006_repair_website_vendor_setting.sql](migrations/202612100006_repair_website_vendor_setting.sql) | Memulihkan toggle Vendor dan pembatasan proyeksi publik; default OFF, nilai ON existing dipertahankan. Aman dijalankan ulang. |
   | 2 | [202612100007_package_card_summary.sql](migrations/202612100007_package_card_summary.sql) | Ringkasan kartu paket dan penanda layanan WO. |
   | 3 | [202612100008_general_gallery.sql](migrations/202612100008_general_gallery.sql) | Modul Galeri, permission, RLS dan RPC publik. |
   | 4 | [202612100009_video_free_50mb.sql](migrations/202612100009_video_free_50mb.sql) | Batas database/bucket 50 MB dan durasi 5 menit. |

   File 007 dan 008 dijalankan sekali. Jika transaksi error, hentikan dan perbaiki error tersebut sebelum file berikutnya. File 006 juga memperbaiki toggle jika migration 003 sebelumnya terlewat; migration 002/004/005 tetap diperlukan.
3. Jalankan [check_gallery_update.sql](check_gallery_update.sql). Pastikan kolom baru dan RPC muncul; kedua bucket tetap private dan batasnya `52428800`. Di Storage → Settings pastikan batas global proyek minimal 50 MB. SQL bucket tidak menaikkan batas global akun Free.
4. Deploy ulang **Edge Function `organizer-api`** dari source terbaru. Ini wajib agar unggah video memakai batas baru dan pemeriksaan metadata yang sesuai. Dari terminal yang sudah memiliki Supabase CLI dan login:

   ```powershell
   supabase functions deploy organizer-api --project-ref PROJECT_REF_LIVINA
   ```

   Ganti project ref sesuai Livina. Jika menggunakan Dashboard editor, salin seluruh isi `supabase/functions/organizer-api/index.ts`, lalu Deploy. Pertahankan secret existing, termasuk `ORGANIZER_ALLOWED_ORIGINS` yang memuat `https://livinawedding.vercel.app`. Tidak ada secret baru. Jangan menaruh service-role key pada frontend/GitHub. Jika worker lama masih dipakai, restart worker dengan source `supabase/worker/media-worker.mjs` terbaru; unggah MP4 baru melalui admin tidak membutuhkan worker.
5. Update GitHub setelah SQL dan Edge Function selesai. Periksa perubahan terlebih dahulu:

   ```powershell
   git status --short
   git add src supabase tests
   git commit -m "Add public gallery and improve package and video presentation"
   git push
   ```

   Perintah mengasumsikan branch saat ini sudah memiliki upstream. Tinjau file yang staged sebelum commit. File sementara `.tmp` dan catatan pribadi tidak perlu dimasukkan. Tunggu deployment Vercel **Ready**. Tidak ada dependency atau environment frontend baru.
6. Muat ulang admin. Jika session lama belum menampilkan izin baru, keluar lalu login lagi. Role admin sistem otomatis memiliki izin Galeri; role lain perlu `gallery_items.read/create/update/delete/publish` sesuai kebutuhan, ditambah izin media untuk memilih/unggah.
7. Buka **Galeri** di admin, pilih Foto atau Video, unggah media, atur urutan, lalu pilih **Terbit** dan Simpan. Nama dipakai internal, tanpa caption publik. Galeri kosong tidak ditampilkan. Vendor & Hasil Karya tetap OFF sampai diaktifkan melalui Pengaturan Website yang berstatus Terbit.
8. Di **Paket**, isi **Ringkasan manfaat pada kartu paket** (maksimal 8 baris) untuk teks ringkas khusus tiap paket. Jika kosong, kartu mengambil ringkasan dari kelompok layanan. Rincian lengkap, harga, pax dan pilihan venue tetap tersimpan. Pilih cakupan **Layanan WO saja** hanya untuk paket crew/WO; jenis layanan kartu dan filter mengikuti penanda yang sama.

## Hasil yang ditampilkan

- Filter dan label kartu konsisten: All In — Termasuk Venue & Catering; Non Venue — Termasuk Catering; Tanpa Venue & Catering; Layanan WO.
- Thumbnail video utama melebar, tombol play berada di tengah, judul section berada **di dalam thumbnail**. Tidak ada nama atau deskripsi tiap video. Panah, swipe, indikator dan pemutaran melalui modal tetap tersedia.
- Galeri muncul setelah Client/Testimoni dan sebelum Vendor. Tab berbentuk pill Foto/Video, masing-masing mulai 5 item. Tombol tampilkan lebih banyak menambah 5 pada tab aktif; berpindah tab mempertahankan jumlah yang sudah dibuka. Foto detail tidak dipotong; menutup video menghentikan pemutaran.
- Video admin: MP4 H.264 dengan audio AAC atau tanpa audio, maksimal **50 MB / 300 detik / Full HD**, termasuk video vertikal. Poster otomatis dan bisa diganti. File besar disalin di Storage lalu hanya metadata MP4 yang dibaca bertahap sebelum status Siap; file tetap private sampai direferensikan konten terbit. Jaringan lambat tetap dapat memerlukan retry.
- Supabase Free membatasi unggah global hingga 50 MB: [dokumentasi resmi](https://supabase.com/docs/guides/storage/uploads/file-limits). Versi ini tidak mengaktifkan 100 MB atau mengubah langganan.

## Pemeriksaan setelah deploy

Periksa `/`, `/style-1`, `/style-2`: kartu memiliki ringkasan, filter sesuai label, video centered dan judul berada di thumbnail. Uji Foto/Video → tampilkan lebih banyak → pindah tab → buka/tutup modal. Media draft tidak boleh terlihat di publik. Coba simpan Pengaturan Website dan paket existing. Untuk perubahan SEO, Google tetap perlu crawl ulang.
