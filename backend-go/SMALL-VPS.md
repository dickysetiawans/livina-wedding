# VPS Livina 1 GB dengan Nginx existing

Gunakan profil ini untuk VPS yang juga menjalankan aplikasi undangan. Nginx host dan Certbot sudah menangani `livina-api.duckdns.org`. Jangan menjalankan `compose.yaml` default pada VPS ini karena profil tersebut membawa Caddy dan limit lebih besar.

Profil ini bernama project Docker `livina`. Ia membuat PostgreSQL 16 dan volume Livina tersendiri; tidak menghubungkan atau mengubah container `invitation-deploy-api-1`, `invitation-deploy-db-1`, PostgreSQL 18 existing, maupun file konfigurasi domain undangan. Data Supabase tidak diimpor otomatis.

| Komponen | Konfigurasi awal |
|---|---|
| API | RAM maksimum 256 MiB, CPU 0.5, Go soft memory limit 128 MiB |
| PostgreSQL Livina | RAM maksimum 192 MiB, CPU 0.35, shared buffers 32 MB |
| Koneksi API ke DB | Maksimum 4 |
| Hash password | Satu operasi login/aktivasi/ganti password serentak, parameter Argon2id tetap sama |
| Pemrosesan media | Satu finalisasi serentak |
| Port host | Hanya `127.0.0.1:8082` menuju API container port 8080 |
| Database | Tidak memiliki published port host |
| Log | Maksimum dua file 5 MB per layanan |

Batas container bukan reservasi atau jaminan cukup untuk setiap beban. Uji foto, video, login, dan aplikasi undangan secara bersamaan sambil memantau `docker stats`, `free -h`, dan disk. GOMEMLIMIT hanya membatasi memori yang dikelola Go secara lunak; penggunaan FFmpeg dan memori container lain tetap ikut dihitung host.

## Instalasi dari paket prebuilt

1. Di VPS, jalankan `uname -m`. Paket `linux-amd64` hanya untuk `x86_64`; jangan memasangnya pada `aarch64`/ARM64.
2. Upload paket `livina-small-vps-linux-amd64.tar.gz` ke `/root/` melalui SCP port SSH publik `20153`.
3. Untuk instalasi baru:

   ```sh
   mkdir -p /opt/livina-go
   tar -xzf /root/livina-small-vps-linux-amd64.tar.gz -C /opt/livina-go
   cd /opt/livina-go/backend-go
   cp .env.small-vps.example .env.small-vps
   chmod 600 .env.small-vps
   openssl rand -hex 32
   openssl rand -hex 32
   nano .env.small-vps
   ```

   Isi kedua password database dengan hasil random berbeda. Isi email admin dan password awal minimal 12 karakter berhuruf dan angka. Contoh `REPLACE_...` wajib diganti. SMTP dapat tetap kosong sampai fitur undangan diperlukan. Jangan memakai password/database aplikasi undangan. Semua command `sh scripts/small-vps.sh` di bawah otomatis memakai `.env.small-vps`, project `livina`, dan file `compose.small-vps.yaml`.
4. Validasi lalu jalankan bertahap. Jika satu command gagal, hentikan dan baca log sebelum berikutnya:

   ```sh
   sh scripts/small-vps.sh config --quiet
   sh scripts/small-vps.sh build api
   sh scripts/small-vps.sh up -d postgres
   sh scripts/small-vps.sh ps
   sh scripts/small-vps.sh --profile tools run --rm setup migrate
   sh scripts/small-vps.sh --profile tools run --rm setup admin
   ```

   `build api` hanya memasang runtime, FFmpeg dan binary yang sudah dibuat di komputer pengembang. Tidak mengompilasi Go di VPS. PostgreSQL harus healthy sebelum melanjutkan. Jalankan command admin sekali untuk akun awal, lalu kosongkan ADMIN_PASSWORD pada `.env.small-vps`.
5. Mulai API dan uji jalur Nginx existing:

   ```sh
   sh scripts/small-vps.sh up -d api
   curl --fail http://127.0.0.1:8082/healthz
   curl --fail https://livina-api.duckdns.org/healthz
   docker stats --no-stream
   ```

   Kedua health check harus memuat `provider: go` dan `status: ok`. Nginx harus meneruskan `/` ke `127.0.0.1:8082` dan meneruskan `X-Livina-Client-IP $remote_addr`. Wrapper mengizinkan IP proxy Docker yang tercantum pada TRUSTED_PROXY_CIDRS; sesuaikan hanya jika subnet Docker Anda berbeda.

## Frontend Vercel

Set `NEXT_PUBLIC_BACKEND_PROVIDER=go` dan `NEXT_PUBLIC_GO_API_URL=https://livina-api.duckdns.org` di Preview terlebih dahulu, lalu redeploy. Tambahkan origin Preview/branch alias yang benar pada ALLOWED_ORIGINS sebelum pengujian. Perubahan `.env.small-vps` diterapkan dengan `sh scripts/small-vps.sh up -d api`. Sesuaikan FRONTEND_URL jika undangan akun perlu menuju Preview.

Login memakai akun Go baru. Website awal kosong; isi data uji atau migrasikan data dari Supabase secara terpisah sebelum beralih ke Production. Jangan mengubah konfigurasi Production hanya karena health check berhasil.

## Troubleshooting

```sh
sh scripts/small-vps.sh logs --tail=80 api postgres
sh scripts/small-vps.sh ps
free -h
```

`502` pada domain tetapi health lokal berhasil berarti periksa proxy Nginx existing. `exec format error` berarti binary tidak cocok dengan arsitektur. `OOMKilled` berarti container melewati batas memori; periksa beban dan pertimbangkan kapasitas sebelum menaikkan limit pada host 1 GB. PostgreSQL healthy tidak menggantikan pemeriksaan disk dan backup.

## Update dan backup

Simpan `.env.small-vps` dan backup database serta media. Paket baru tidak boleh menimpa konfigurasi rahasia; paket distribusi hanya membawa `.env.small-vps.example`. Jangan menjalankan `down -v`, menghapus volume, atau menghentikan project undangan.

Untuk backup database gunakan `sh scripts/small-vps.sh exec -T postgres pg_dump -U postgres -d livina -Fc`. Media berada di volume project `livina`. Ikuti strategi backup pada README dengan wrapper ini, agar command tetap menargetkan project Livina.

## Menyiapkan binary dari source di Windows

Dari `backend-go`, dengan Go 1.26 terpasang:

```powershell
$env:GOOS='linux'
$env:GOARCH='amd64'
$env:CGO_ENABLED='0'
go build -p 2 -trimpath -ldflags '-s -w' -o prebuilt/livina-api ./cmd/api
```

Variabel environment pada contoh berlaku pada sesi PowerShell itu. Buka terminal baru untuk kembali ke environment default. File prebuilt/dist diabaikan Git. Paket rilis harus mencakup binary, `Dockerfile.prebuilt`, profil small-vps, wrapper, bootstrap/runtime migration Go, dan migration organizer dari source versi yang sama.

Profil telah divalidasi lewat Compose config dan unit test Go, tetapi belum dijalankan pada VPS pengguna. Batas resource adalah titik awal yang perlu diukur pada VPS nyata.
