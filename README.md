# Portal MUSCAB II DPC PERADI SAI Medan

Portal resmi pendaftaran dan manajemen peserta **Musyawarah Cabang (MUSCAB) II** Dewan Pimpinan Cabang PERADI Suara Advokat Indonesia Medan — sistem e-Muscab Online berbasis digital, mulai dari pendaftaran, verifikasi, e-voting, hingga rekapan suara secara transparan.

> Dikembangkan oleh **Irwan, S.H.** berkolaborasi dengan **Replit** © 2026  
> Bagian dari ekosistem **Entity Hub Networking**

---

## Fitur Utama

| Modul | Deskripsi |
|---|---|
| **Pendaftaran Peserta** | Form online multipart: selfie, bukti transfer, foto KTA |
| **Live Stats** | Statistik peserta & calon real-time (polling 30 detik) |
| **Kuorum Live** | Monitor kehadiran hari-H dengan indikator kuorum |
| **Rekapan e-Voting** | Hasil suara Ketua & Sekjend live di layar |
| **Panel Admin** | Multi-role: verifikasi, check-in, kelola peserta, kelola admin |
| **Forum Anggota** | Diskusi anggota (member-only) |
| **Dokumen & LPJ** | Halaman dokumen dan laporan pertanggungjawaban |

---

## Stack Teknologi

```
Frontend   : React 19 + Vite 7 + Tailwind CSS 4 + Framer Motion
Backend    : Express 5 + Node.js 22 + TypeScript 5.9
Database   : PostgreSQL + Drizzle ORM
Auth       : bcryptjs + signed cookie session
Upload     : multer → local disk (deploy: Linode VPS)
Validation : Zod v4 + drizzle-zod
API Codegen: Orval (OpenAPI → React Query hooks + Zod schemas)
Build      : esbuild (API) + Vite (frontend)
Process    : PM2 + Nginx reverse proxy
```

---

## Struktur Project

```
.
├── artifacts/
│   ├── api-server/          # Express backend (port 8080)
│   │   ├── src/
│   │   │   ├── routes/      # peserta, admin, member, forum, suara, storage
│   │   │   └── lib/         # adminAuth, memberAuth, objectStorage, logger
│   │   └── uploads/         # File upload peserta (selfie, KTA, bukti bayar)
│   └── peradi-portal/       # React frontend (port 21575)
│       └── src/
│           ├── App.tsx       # Semua halaman publik
│           └── AdminPanel.tsx # Panel admin
├── lib/
│   ├── api-spec/            # OpenAPI spec (source of truth)
│   ├── api-client-react/    # Generated React Query hooks
│   ├── api-zod/             # Generated Zod schemas
│   ├── db/                  # Drizzle schema + migrations
│   └── object-storage-web/  # Upload component library
├── deploy/
│   ├── setup-server.sh      # Setup awal Linode VPS (jalankan sekali)
│   ├── deploy.sh            # Deploy/update dari GitHub
│   ├── pm2-setup.sh         # Setup PM2 startup
│   ├── ecosystem.config.cjs # PM2 process config
│   └── nginx.conf           # Nginx reverse proxy config
└── scripts/                 # Utility scripts workspace
```

---

## Development

### Prasyarat

- Node.js 22+
- pnpm 10+
- PostgreSQL 15+

### Setup lokal

```bash
# 1. Clone repo
git clone https://github.com/irwxx1/Entityhub-Agent12.git
cd Entityhub-Agent12

# 2. Install dependencies
pnpm install

# 3. Buat file .env di root
cat > .env << EOF
DATABASE_URL=postgresql://postgres:password@localhost:5432/peradi_muscab
SESSION_SECRET=your-random-secret-here
ADMIN_USERNAME=admin
ADMIN_PASSWORD=your-admin-password
EOF

# 4. Push schema database
pnpm --filter @workspace/db run push

# 5. Jalankan dev server
# Terminal 1 — API Server
pnpm --filter @workspace/api-server run dev

# Terminal 2 — Frontend
pnpm --filter @workspace/peradi-portal run dev
```

Portal tersedia di: `http://localhost:21575`  
API tersedia di: `http://localhost:8080/api`

### Perintah penting

```bash
# Typecheck semua packages
pnpm run typecheck

# Build semua packages
pnpm run build

# Regenerate API hooks dari OpenAPI spec (setelah ubah openapi.yaml)
pnpm --filter @workspace/api-spec run codegen

# Push perubahan DB schema
pnpm --filter @workspace/db run push
```

---

## Deploy ke Linode VPS

### Prasyarat Server

- Ubuntu 22.04 LTS
- Minimum: 2 vCPU, 4GB RAM, 80GB SSD
- Port 22 (SSH), 80 (HTTP), 443 (HTTPS) terbuka

### Langkah Deploy (Pertama Kali)

```bash
# 1. SSH ke server sebagai root
ssh root@IP_SERVER_LINODE

# 2. Clone repo
git clone https://github.com/irwxx1/Entityhub-Agent12.git /var/www/peradi

# 3. Jalankan setup server (install Node, PostgreSQL, Nginx, PM2)
bash /var/www/peradi/deploy/setup-server.sh
```

> ⚠️ **Simpan** output dari `setup-server.sh` — berisi password database dan admin yang di-generate otomatis.

```bash
# 4. Setup PM2 startup
bash /var/www/peradi/deploy/pm2-setup.sh

# 5. Konfigurasi Nginx
cp /var/www/peradi/deploy/nginx.conf /etc/nginx/sites-available/peradi
# Edit domain di nginx.conf:
nano /etc/nginx/sites-available/peradi
# Ganti: portal.peradi-sai-medan.com → domain kamu yang sebenarnya

ln -s /etc/nginx/sites-available/peradi /etc/nginx/sites-enabled/
nginx -t && systemctl reload nginx

# 6. Deploy pertama kali
bash /var/www/peradi/deploy/deploy.sh

# 7. Pasang SSL (setelah domain sudah pointing ke server)
certbot --nginx -d portal.peradi-sai-medan.com
```

### Update / Re-deploy (Manual)

Setiap ada perubahan kode di GitHub, cukup jalankan dari server:

```bash
bash /var/www/peradi/deploy/deploy.sh
```

Script ini otomatis: pull → install → build → push schema → restart PM2.

---

### Auto-Deploy via GitHub Actions (Push to Deploy)

Setiap kali kamu push ke branch `main`, GitHub Actions akan otomatis SSH ke server Linode dan menjalankan `deploy.sh` — tanpa perlu intervensi manual.

#### Setup (sekali saja):

**1. Buat SSH key khusus untuk deploy di server Linode:**

```bash
ssh root@IP_SERVER_LINODE

# Buat SSH key pair tanpa passphrase
ssh-keygen -t ed25519 -C "github-actions-deploy" -f ~/.ssh/deploy_key -N ""

# Daftarkan public key ke authorized_keys server
cat ~/.ssh/deploy_key.pub >> ~/.ssh/authorized_keys

# Tampilkan private key (akan di-copy ke GitHub Secrets)
cat ~/.ssh/deploy_key
```

**2. Tambahkan 3 Secrets ke repo GitHub:**

Buka: `https://github.com/irwxx1/Entityhub-Agent12` → **Settings** → **Secrets and variables** → **Actions** → **New repository secret**

| Secret Name | Isi |
|---|---|
| `LINODE_HOST` | IP address server Linode (misal: `172.105.x.x`) |
| `LINODE_USER` | User SSH (misal: `root` atau `peradi`) |
| `LINODE_SSH_KEY` | Seluruh isi file `~/.ssh/deploy_key` (termasuk baris `-----BEGIN...` dan `-----END...`) |

**3. Selesai!** Setiap push ke `main` akan memicu deploy otomatis.

Cek status workflow di: `https://github.com/irwxx1/Entityhub-Agent12/actions`

### Monitoring

```bash
# Status proses
pm2 status

# Log realtime
pm2 logs peradi-api

# Log error
tail -f /var/log/peradi/error.log
tail -f /var/log/nginx/peradi-error.log
```

---

## Variabel Lingkungan (Environment Variables)

| Variabel | Wajib | Keterangan |
|---|---|---|
| `DATABASE_URL` | ✅ | PostgreSQL connection string |
| `SESSION_SECRET` | ✅ | Secret untuk signing session cookie (min 32 karakter) |
| `NODE_ENV` | ✅ | `development` atau `production` |
| `PORT` | ✅ | Port API server (default: 8080) |
| `ADMIN_USERNAME` | Opsional | Username admin pertama (seed saat startup) |
| `ADMIN_PASSWORD` | Opsional | Password admin pertama (seed saat startup) |
| `FONNTE_API_KEY` | Opsional | API token dari [Fonnte.com](https://fonnte.com) untuk notifikasi WhatsApp otomatis |

---

## Role Admin

| Role | Akses |
|---|---|
| `full_access` | Semua fitur termasuk kelola admin users & e-voting |
| `registrasi` | Verifikasi & kelola peserta |
| `keuangan` | Verifikasi pembayaran |
| `spectator` | Read-only — melihat semua data |

> ⚠️ `full_access` **tidak otomatis** diinclude di `requireRole()`. Tulis eksplisit di setiap route yang butuh akses penuh.

---

## Arsitektur Keamanan

- **Session auth**: signed cookie (bcrypt + cookie-parser) — bukan JWT
- **File upload**: multer dengan whitelist MIME type (jpg/png/webp/pdf, maks 10MB)
- **Path traversal**: filename divalidasi, tidak boleh mengandung `..` atau `/`
- **Rate limiting**: Nginx membatasi upload (5 req/menit) dan API (20 req/detik)
- **Object storage**: file disimpan di `uploads/` dengan nama UUID, tidak bisa ditebak
- **Admin endpoint**: semua route `/api/admin/*` wajib melalui `requireAdmin`

---

## Agenda MUSCAB II

| Item | Detail |
|---|---|
| **Pendaftaran** | 06 Juli – 13 Juli 2026 |
| **Hari-H MUSCAB** | Sabtu, 25 Juli 2026 |
| **Tempat** | Grand Inna Medan, Jl. Balai Kota No.2, Kesawan, Medan |
| **Kuorum** | > 50% + 1 dari total anggota (±900 anggota) |

---

## Roadmap Pending

- [ ] **SSL/HTTPS** — pasang Let's Encrypt Certbot setelah domain live
- [x] **Notifikasi WhatsApp** — WA otomatis via Fonnte saat pembayaran terverifikasi/ditolak & check-in
- [ ] **Backup DB otomatis** — cron job `pg_dump` harian di Linode
- [ ] **Forum UI** — halaman diskusi anggota (backend sudah siap)
- [ ] **Audit log admin** — catat setiap tindakan admin ke DB

---

## Kontribusi & Pengembangan

Project ini adalah bagian dari **Entity Hub Networking** oleh Irwan, S.H.  
Dikembangkan dengan filosofi: **AI dan manusia sebagai partner setara, bukan atasan-bawahan**.

```
Dikembangkan oleh Irwan, S.H. berkolaborasi dengan Replit © 2026
```
