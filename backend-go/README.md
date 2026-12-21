# Backend Go Livina Wedding

Untuk VPS 1 GB dengan Nginx existing, gunakan [panduan profil small-vps](SMALL-VPS.md), bukan Compose default di bawah.

Backend mandiri untuk PostgreSQL di VPS. Frontend tetap Next.js di Vercel. Supabase tetap didukung sebagai pilihan default; Go tidak meneruskan request ke Supabase.

```text
Browser → Vercel (halaman, cookie HttpOnly, proxy admin, PDF)
                      ↓ HTTPS
            livina-api.duckdns.org
                      ↓ Caddy
                    Go API
                   /      \
          PostgreSQL      Volume media privat
```

Go mempertahankan endpoint dan JSON yang dipakai frontend sekarang. SQL `organizer` yang sama dipakai kembali pada PostgreSQL lokal: relasi, validasi, publish guard, public projection, RLS, dan izin tidak ditulis ulang menjadi aturan berbeda. Schema `auth`/`storage` pada bootstrap hanya kompatibilitas lokal, bukan layanan Supabase. Sesi dan password mandiri berada pada schema privat `go_backend`.

## Cakupan

| Bagian | Implementasi |
|---|---|
| Login, refresh, logout | Token opaque acak, hanya digest tersimpan, refresh satu kali, akun/role aktif diperiksa ulang |
| Password | Argon2id via x/crypto, salt acak, ganti/reset dengan konfirmasi password saat ini, sesi target dicabut |
| Undangan akun | SMTP TLS dan halaman accept-invite existing; wajib konfigurasi SMTP untuk membuat akun baru |
| Pengguna, role, permission | RLS PostgreSQL existing; editor tidak otomatis mendapat akses; admin terakhir dilindungi |
| Semua modul konten | Daftar/search/filter/pagination, create/update/delete, status draft/terbit, template aktif |
| Paket | Kategori, subkategori, kelompok benefit, pax, harga, venue, vendor, ringkasan, tipe catering, publikasi satu katalog |
| Crew/Client | Acara, jabatan, founder, penugasan Crew per acara, media opsional |
| Vendor/galeri/film | Existing toggle vendor OFF, Foto/Video, poster otomatis dari frontend, urutan dan publikasi |
| Media | Upload langsung ke VPS memakai tiket satu kali; file privat, validasi FFprobe/FFmpeg, akses bertiket 60 detik dan HTTP Range |
| SEO/Instagram/favicon | Kontrak pengaturan sama; metadata/favicon tetap dirender frontend |
| PDF dan WhatsApp | Tetap dijalankan frontend, memakai data publik dari provider terpilih |

Batas video tetap 50 MB/5 menit/Full HD agar kompatibel dengan frontend saat ini. Foto WebP maksimal 5 MB. Go membutuhkan FFmpeg + FFprobe; Dockerfile sudah menyertakannya. Tidak ada runtime Node, Deno, PostgREST, Supabase Auth, atau Supabase Storage pada VPS Go.

## Menyiapkan VPS

VPS harus Linux dengan akses root/sudo, bisa menjalankan Docker Engine + Compose, memiliki IP publik, dan bisa menerima port 80/443. Mulai perencanaan dengan 2 vCPU/4 GB RAM; disk dan bandwidth ditentukan jumlah video. Ini kebutuhan teknis awal, bukan konfirmasi paket tertentu dari penyedia. Halaman member VPS tidak menampilkan spesifikasi yang dapat diverifikasi tanpa akun.

PostgreSQL disertakan pada Compose dan **tidak dipublish ke internet**. Go hanya dapat dijangkau melalui Caddy. Domain DuckDNS gratis dapat diarahkan ke IP VPS; HTTPS ditangani Caddy. Daftarkan subdomain yang tersedia sendiri, misalnya `NAMA-ANDA.duckdns.org`; nama contoh tidak dipesan oleh source ini. Jika IP VPS tetap, cukup update IP di dashboard DuckDNS. Jika berubah, gunakan updater dari dokumentasi resmi DuckDNS.

Referensi: [DuckDNS](https://www.duckdns.org/install.jsp), [Caddy HTTPS](https://caddyserver.com/docs/automatic-https), [Vercel routing backend eksternal](https://vercel.com/docs/routing/rewrites).

## Instalasi baru pada VPS

Langkah ini untuk **database Go baru**, bukan dijalankan di SQL Editor Supabase. Belum ada tindakan pada VPS atau Supabase produksi dari implementasi lokal ini.

1. Pasang Docker Engine + Compose sesuai distro Linux. Buka 80/tcp dan 443/tcp, serta SSH hanya dari jaringan pengelola bila memungkinkan. Jangan membuka 5432 atau 8080.
2. Commit/push perubahan source dahulu (`backend-go`, `.dockerignore`, `.env.example`, `src`, `tests`, serta `supabase` termasuk migration terbaru); jangan memasukkan `.env` atau `.tmp`. Clone repository terbaru ke VPS, lalu masuk `backend-go/`. Buat `.env` dari `.env.example` dan batasi izin file:

   ```sh
   cp .env.example .env
   chmod 600 .env
   openssl rand -hex 32
   openssl rand -hex 32
   ```

   Gunakan dua hasil berbeda untuk `POSTGRES_PASSWORD` dan `API_DB_PASSWORD`. Isi domain/IP DuckDNS, URL HTTPS backend, frontend Vercel, email admin dan password awal yang kuat. Isi SMTP bila ingin undangan akun. Jangan menaruh password database, SMTP, atau ADMIN_PASSWORD di Vercel `NEXT_PUBLIC_*`.
3. Bangun image dan mulai PostgreSQL:

   ```sh
   docker compose build api
   docker compose up -d postgres
   docker compose --profile tools run --rm setup migrate
   docker compose --profile tools run --rm setup admin
   ```

   Command migrate menjalankan bootstrap lalu semua migration existing sesuai nama dan mencatat checksum secara atomik. Bisa diulang untuk migration baru; perubahan file migration yang sudah diterapkan akan ditolak. Command admin membuat akun awal sekali dan tidak mencetak password. Tidak otomatis memasukkan seed contoh atau mengimpor data Supabase.
4. Hapus nilai `ADMIN_PASSWORD` dari `.env` setelah akun berhasil dibuat. Mulai aplikasi:

   ```sh
   docker compose up -d api caddy
   curl --fail https://NAMA-ANDA.duckdns.org/healthz
   ```

   Health harus menghasilkan `{"provider":"go","status":"ok"}` (urutan key dapat berbeda). Sertifikat memerlukan DNS ke IP yang benar dan port 80/443 terjangkau. Pastikan log Caddy tidak menampilkan error sertifikat.
5. Buka deployment **Vercel Preview** terpisah dulu. Set environment berikut pada project/context Preview lalu Redeploy:

   ```dotenv
   NEXT_PUBLIC_BACKEND_PROVIDER=go
   NEXT_PUBLIC_GO_API_URL=https://NAMA-ANDA.duckdns.org
   ```

   Tambahkan origin Preview yang tepat ke `ALLOWED_ORIGINS` backend; jangan menggunakan wildcard. `FRONTEND_URL` untuk undangan harus merupakan origin frontend yang terdaftar pada allowlist. Caddy menimpa header IP klien; `TRUSTED_PROXY_CIDRS` default Docker 172.16.0.0/12 dapat disesuaikan jika jaringan Docker Anda berbeda. Go tidak memercayai X-Forwarded-For kiriman internet.
6. Uji login, undangan email, semua modul, paket, upload/crop foto, video vertikal/horizontal, modal, PDF, draft versus terbit, dan perangkat mobile. Docker/HTTPS/SMTP/FFmpeg perlu diuji pada VPS nyata sebelum cutover produksi.
7. Setelah data dipindah dan hasil cocok, ubah dua environment yang sama pada Production dan Redeploy. Seluruh pemilihan provider adalah **build-time Next.js**, bukan tombol admin yang berubah seketika. Saat berganti provider, sesi lama tidak berlaku; login ulang.

## Kembali ke Supabase

```dotenv
NEXT_PUBLIC_BACKEND_PROVIDER=supabase
NEXT_PUBLIC_SUPABASE_URL=https://PROJECT-LIVINA.supabase.co
NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=KEY_PUBLIK_EXISTING
```

Redeploy Vercel. Go URL dapat dibiarkan terisi karena tidak dipakai ketika provider Supabase dipilih. Tidak ada fallback otomatis ketika satu backend gagal: ini mencegah data tertulis diam-diam ke database berbeda.

**Kedua backend tidak otomatis berbagi atau menyinkronkan data.** Konten Supabase existing tidak ikut pindah hanya dengan mengganti environment. Sebelum cutover, perlu ekspor/impor `organizer` beserta UUID akun, relasi, semua foto/video dan poster; cocokkan jumlah dan checksum file. Simpan UUID agar URL paket existing tetap valid. Kredensial dan sesi Supabase tidak langsung kompatibel dengan Go; rencanakan undangan/reset akun Go. Jangan menjalankan dump Supabase mentah di atas database Go: role sistem, Auth dan Storage perlu pemetaan. Pengalihan produksi dan migrasi data memerlukan proses staging tersendiri; source ini tidak menghapus atau mengubah data produksi.

## Update berikutnya

Setelah pull source baru di VPS:

```sh
docker compose build api
docker compose --profile tools run --rm setup migrate
docker compose up -d api caddy
```

Jika field/modul admin berubah, dari root repository jalankan `node backend-go/scripts/sync-modules.cjs`, review diff, lalu commit manifest Go bersama migration/frontend. Manifest membatasi field CRUD yang diterima Go; SQL tetap membatasi relasi dan izin.

## Backup dan operasi

Backup harus mencakup **PostgreSQL + volume media**, bukan database saja. Simpan salinan di luar VPS. Contoh snapshot konsisten dalam maintenance singkat (aplikasi sementara berhenti):

```sh
mkdir -p backups
chmod 700 backups
docker compose stop api
# Jalankan dari backend-go; jangan menjalankan migration saat snapshot.
docker compose exec -T postgres pg_dump -U postgres -d livina -Fc > backups/livina.dump
docker compose run --rm --no-deps --entrypoint tar api -cz -C /var/lib/livina/media . > backups/media.tar.gz
docker compose start api
chmod 600 backups/*
```

Jika salah satu perintah backup gagal, tetap jalankan `docker compose start api`, periksa error, dan jangan menganggap backup selesai. Uji restore pada VPS/database staging. Simpan backup bertanggal dan pantau disk/bandwidth; contoh nama statis di atas jangan menimpa satu-satunya backup. Volume tidak boleh dihapus dengan `docker compose down -v` pada layanan yang sudah berisi data.

## Pengujian lokal

Go 1.26 diperlukan. Dependency Go yang ditambahkan telah diizinkan: pgx/v5 dan x/crypto beserta dependency transitifnya.

```sh
cd backend-go
go test ./...
go vet ./...
```

Unit test berjalan tanpa database. Integration test dilewati bila `TEST_DATABASE_URL` tidak diisi. Untuk menjalankannya gunakan PostgreSQL **kosong sekali pakai** dengan user setup yang bisa membuat role/schema, lalu `TEST_DATABASE_URL=... go test -count=1 -v ./internal/app`. Test membuat akun/role/konten QA; jangan menggunakan database produksi. PostgreSQL lokal telah dipakai untuk menguji migrasi, login/refresh/logout, seluruh daftar modul admin, CRUD paket lengkap, publication projection, matriks permission, penolakan editor, dan tiket upload sekali pakai. Pengujian container di mesin pengembangan terhalang Docker daemon yang tidak berjalan; validasi deploy/FFmpeg/SMTP nyata tetap harus dilakukan.
