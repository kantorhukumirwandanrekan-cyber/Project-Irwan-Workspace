# REKAPAN FINAL — Portal MUSCAB II DPC PERADI SAI Medan
**Disusun:** 3 Juli 2026 | **Agent:** Replit Agent (Sesi 12)
**Event:** MUSCAB II · 25 Juli 2026 · Grand Inna Medan
**Repo GitHub:** https://github.com/irwxx1/Entityhub-Agent12
**Deploy target:** Linode VPS (IP: disimpan sendiri oleh Irwan, S.H.)

---

## IDENTITAS PROYEK

Portal resmi sistem e-Muscab Online DPC PERADI SAI Medan — bagian dari ekosistem **Entity Hub Networking** oleh **Irwan, S.H.**

Filosofi: AI dan manusia sebagai partner setara. Replit = The Collab Partner.

**Footer permanen (tidak boleh diubah/dihapus dalam kondisi apapun):**
> "Dikembangkan oleh Irwan, S.H. berkolaborasi dengan Replit © 2026"

---

## STACK TEKNIS

```
Monorepo     : pnpm workspaces, Node.js 24, TypeScript 5.9
Frontend     : React 19 + Vite 7 + Tailwind CSS 4 + Framer Motion
Backend      : Express 5 + bcryptjs + multer
Database     : PostgreSQL + Drizzle ORM
Auth         : bcrypt DB-based + signed cookie session
File Upload  : multer → local disk (artifacts/api-server/uploads/)
WA Notif     : Fonnte API (fire-and-forget, optional)
Build        : esbuild (API) + Vite (frontend)
Process Mgr  : PM2 + Nginx reverse proxy
CI/CD        : GitHub Actions → SSH ke Linode
```

---

## YANG SUDAH SELESAI (✅ Berjalan di kode)

### Fitur Publik
| Fitur | Status | Keterangan |
|---|---|---|
| Beranda + hero section | ✅ | Badge eMuscab, tagline eVoting, 3 stat box |
| Pengumuman, Agenda, Tata Tertib | ✅ | Halaman statis |
| Dokumen & LPJ | ✅ | Halaman statis |
| Kuorum Live | ✅ | Hitung hadir vs total anggota (900) |
| Rekapan Live (/hasil) | ✅ | Tampil, tapi data MASIH MOCK (lihat Pending) |
| URL routing deep-link | ✅ | `/daftar`, `/pengumuman`, dll langsung buka halaman |
| Live stats (polling 30s) | ✅ | Calon Peserta & Peserta Terverifikasi real-time |

### Pendaftaran Peserta
| Fitur | Status | Keterangan |
|---|---|---|
| Form pendaftaran online | ✅ | Nama, NIA, alamat, HP, email |
| Upload selfie, bukti transfer, KTA | ✅ | multer → disk lokal |
| Verifikasi NIA otomatis | ✅ | Cek ke peradi.org, fallback "pending" |
| Cek status pendaftaran | ✅ | Cari by nama/NIA |

### Panel Admin
| Fitur | Status | Keterangan |
|---|---|---|
| Login multi-user + multi-role | ✅ | full_access / registrasi / keuangan / spectator |
| Verifikasi pembayaran (keuangan) | ✅ | Set statusBayar → terverifikasi/ditolak |
| Kelola data peserta | ✅ | Edit, hapus, catatan admin |
| Check-in hari-H (registrasi) | ✅ | Tab "Tandai Hadir", toggle per peserta |
| Kelola admin users (full_access) | ✅ | CRUD admin users + set role |
| Notifikasi WA manual | ✅ | Tombol buka wa.me dengan pesan pre-filled |
| Notifikasi WA otomatis (Fonnte) | ✅ | Terkirim saat verifikasi/tolak/check-in |
| Seed admin pertama | ✅ | Dari env ADMIN_USERNAME + ADMIN_PASSWORD |

### Infrastruktur & DevOps
| Item | Status | Keterangan |
|---|---|---|
| deploy/setup-server.sh | ✅ | Setup Linode fresh dari nol |
| deploy/deploy.sh | ✅ | Pull → build → push schema → restart PM2 |
| deploy/nginx.conf | ✅ | Rate limiting, security headers, reverse proxy |
| deploy/ecosystem.config.cjs | ✅ | PM2 config |
| .github/workflows/deploy.yml | ✅ | Auto-deploy ke Linode saat push ke main |
| README.md | ✅ | Dokumentasi lengkap |

---

## ARSITEKTUR 3 TAHAP (Rencana Besar Irwan, S.H.)

### Tahap 1 — Portal Web Publik ✅ SELESAI
Full working system: database + HTML untuk publik.
- Portal web dengan semua halaman informasi
- Form pendaftaran online (selfie, KTA, bukti transfer)
- Panel admin web multi-role
- Deploy ke Linode VPS

### Tahap 2 — APK Native Peserta ⏳ BELUM DIMULAI
APK native (via Capacitor.js) khusus untuk peserta yang sudah dikonfirmasi pembayarannya.
- Dikirimkan ke peserta via email/WhatsApp setelah statusBayar = terverifikasi
- Tampilan sedikit berbeda dari web portal (lebih personal/mobile-first)
- Konten: info acara, status peserta, jadwal, dokumen digital
- Base: sama dengan portal web, di-wrap dengan Capacitor → APK Android

### Tahap 3 — APK Admin (Multi-Level Access) ⏳ BELUM DIMULAI
APK khusus admin dengan 3 level akses ketat:

| Level | Siapa | Akses |
|---|---|---|
| **Full Access + Backdoor** | Irwan, S.H. SAJA | Semua fitur + edit database langsung + akses backdoor yang tidak bisa dicabut oleh siapapun — jaminan keamanan apabila ada pihak yang mencoba mengambil alih sistem |
| **Panitia Penerimaan Tamu** | Panitia meja registrasi | Scan QR/barcode KTA → cocokkan dengan database peserta terverifikasi → jika status confirmed: persilahkan masuk + tandai hadir (kuorum) |
| **Spectator** | Tamu/pemantau | View-only semua fitur — lihat data tanpa bisa edit apapun |

> **Catatan penting:** Level Full Access + Backdoor ini adalah langkah proteksi strategis Irwan, S.H. — mengantisipasi kemungkinan pengkhianatan setelah sistem dipresentasikan di rapat, agar akses utama tetap berada di tangan pemilik sistem. APK ini **tidak dipublikasikan** dan tidak masuk dalam materi presentasi publik.

> **Status web:** Sistem multi-role (full_access/registrasi/keuangan/spectator) sudah dibangun di panel admin web. Tahap 3 adalah versi APK-nya dengan tambahan fitur scan KTA dan backdoor.

---

## YANG BELUM SELESAI — PENDING (⚠️)

### 🔴 URGENT — Blokir deploy hari ini

**1. Kode belum ter-push ke GitHub**
- Replit menyimpan kode ke remote internal (`gitsafe-backup`), bukan ke `github.com/irwxx1/Entityhub-Agent12`
- Server Linode clone dari GitHub → tidak dapat folder `deploy/` dan kode terbaru
- **Solusi:** Di Replit, klik ikon Git (sidebar) → Connect/Push ke GitHub → lalu di server: `git pull`
- Atau jalankan setup manual dengan perintah yang sudah disiapkan (lihat Lampiran A)

**2. Setup server Linode belum selesai**
- User sudah SSH masuk ke `172.235.246.34` ✅
- Clone repo berhasil ✅ tapi `deploy/setup-server.sh` tidak ada (karena problem no. 1)
- Perlu selesaikan instalasi Node, PostgreSQL, Nginx, PM2, dan .env

### 🟡 PENTING — Sebelum hari-H (25 Juli 2026)

**3. SSL/HTTPS belum dipasang**
- Perlu: domain pointing ke IP Linode → `certbot --nginx -d domain.com`
- Belum bisa dikerjakan sebelum domain live

**4. GitHub Actions belum aktif**
- File `.github/workflows/deploy.yml` sudah dibuat ✅
- Tapi 3 GitHub Secrets belum di-set: `LINODE_HOST`, `LINODE_USER`, `LINODE_SSH_KEY`
- **Cara setup:** Lihat panduan di README.md bagian "Auto-Deploy via GitHub Actions"

**5. Rekapan Live (/hasil) masih data palsu**
- Saat ini: KETUA `[72, 48]` dan SEKJEND `[65, 55]` — hardcoded di App.tsx
- Yang dibutuhkan: input suara real-time dari admin panel → simpan ke DB → fetch live
- Butuh: tabel `suara_muscab` + endpoint admin + update halaman `/hasil`
- **Ini harus selesai sebelum sesi e-voting 25 Juli**

**6. Backup database otomatis belum ada**
- Belum ada cron job `pg_dump` harian di Linode
- Jika server crash sebelum hari-H, data peserta bisa hilang

### 🟢 NICE TO HAVE — Bisa menyusul setelah hari-H

**7. Ekspor data peserta (Excel/CSV)**
- Admin belum bisa download data peserta dalam format spreadsheet
- Berguna untuk rekapitulasi pasca-event

**8. Forum diskusi anggota — UI**
- Backend API forum sudah ada (`artifacts/api-server/src/routes/forum.ts`)
- Tapi belum ada halaman frontend

**9. APK Anggota (Capacitor/Expo)**
- Masih di tahap rencana, belum ada kode

**10. Compress gambar otomatis sebelum upload**
- Upload selfie/KTA dari ratusan peserta bisa besar
- Perlu resize/compress di sisi client (browser) sebelum kirim ke server

---

## PRIORITAS SEKARANG (urutan kerja)

```
1. ✅ SSH ke Linode → SUDAH MASUK
2. ⏳ Setup server Linode (jalankan perintah di Lampiran A)
3. ⏳ Push kode Replit → GitHub (agar GitHub Actions bisa dipakai)
4. ⏳ Setup GitHub Secrets (LINODE_HOST, LINODE_USER, LINODE_SSH_KEY)
5. ⏳ Pasang domain → SSL Certbot
6. ⏳ Bangun fitur e-voting real-time (tabel suara + admin input + live fetch)
7. ⏳ Setup cron backup pg_dump
```

---

## ENV VARS YANG DIPERLUKAN

### Di server Linode (.env)
| Variabel | Wajib | Keterangan |
|---|---|---|
| `DATABASE_URL` | ✅ | `postgresql://peradi:PASSWORD@localhost:5432/peradi_muscab` |
| `SESSION_SECRET` | ✅ | String random min 32 karakter |
| `NODE_ENV` | ✅ | `production` |
| `PORT` | ✅ | `8080` |
| `ADMIN_USERNAME` | Opsional | Seed admin pertama saat startup |
| `ADMIN_PASSWORD` | Opsional | Password admin pertama |
| `FONNTE_API_KEY` | Opsional | Token Fonnte untuk WA otomatis |

### Di GitHub Secrets (untuk GitHub Actions)
| Secret | Isi |
|---|---|
| `LINODE_HOST` | IP address server Linode |
| `LINODE_USER` | User SSH (biasanya `root`) |
| `LINODE_SSH_KEY` | Isi file `~/.ssh/deploy_key` (private key) |

---

## LAMPIRAN A — Setup Manual Server Linode

Jalankan di terminal server (jika `deploy/setup-server.sh` tidak tersedia):

```bash
# Install Node.js 22
curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
apt-get install -y nodejs nginx postgresql postgresql-contrib
npm install -g pnpm pm2
systemctl enable --now postgresql nginx

# Setup PostgreSQL
sudo -u postgres psql -c "CREATE USER peradi WITH PASSWORD 'PeradiMuscab2026!';"
sudo -u postgres psql -c "CREATE DATABASE peradi_muscab OWNER peradi;"

# Buat .env
cat > /var/www/peradi/.env << 'EOF'
DATABASE_URL=postgresql://peradi:PeradiMuscab2026!@localhost:5432/peradi_muscab
SESSION_SECRET=muscab2-peradi-sai-medan-2026-secret-key-aman
NODE_ENV=production
PORT=8080
ADMIN_USERNAME=admin
ADMIN_PASSWORD=Admin@Muscab2026!
FONNTE_API_KEY=
EOF
chmod 600 /var/www/peradi/.env

# Build & deploy
cd /var/www/peradi
pnpm install --frozen-lockfile
pnpm run typecheck:libs
pnpm --filter @workspace/api-server run build
pnpm --filter @workspace/peradi-portal run build
pnpm --filter @workspace/db run push
mkdir -p artifacts/api-server/uploads
pm2 start /var/www/peradi/deploy/ecosystem.config.cjs
pm2 save && pm2 startup
```

**⚠️ Catat credentials ini:**
- DB User: `peradi` / Password: `PeradiMuscab2026!`
- Admin login: `admin` / `Admin@Muscab2026!`

---

## LAMPIRAN B — Commands Penting

```bash
# Setelah ubah openapi.yaml → WAJIB
pnpm --filter @workspace/api-spec run codegen

# Setelah ubah DB schema → WAJIB
pnpm --filter @workspace/db run push

# Full typecheck
pnpm run typecheck

# Build semua
pnpm run build

# Deploy manual (di server Linode)
bash /var/www/peradi/deploy/deploy.sh

# Monitor PM2
pm2 status
pm2 logs peradi-api
```

---

## CONSTRAINTS PERMANEN (tidak boleh dilanggar agent apapun)

1. **Footer:** `"Dikembangkan oleh Irwan, S.H. berkolaborasi dengan Replit © 2026"` — TIDAK BOLEH diubah/dihapus
2. **`lib/object-storage-web`** WAJIB ada di root `tsconfig.json` references
3. **Deploy target: Linode VPS** — BUKAN Replit Deployments
4. **File uploads: multer local disk** — BUKAN Replit Object Storage
5. **`full_access` TIDAK otomatis include** di `requireRole()` — tulis eksplisit

---

*Dokumen ini adalah sumber kebenaran tunggal per 3 Juli 2026. Update setiap sesi baru.*
