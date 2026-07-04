# REKAPAN SESI 2 — Diskusi Redesign Portal MUSCAB II
**Tanggal:** 3 Juli 2026
**Status:** PLANNING — belum ada kode yang diimplementasikan ke portal utama

---

## KONTEKS

Portal MUSCAB II DPC PERADI SAI Medan sudah berjalan (fungsional), tapi user ingin redesign tampilan homepage sebelum presentasi besok dan sekaligus menjadi **base apps** untuk event hari-H (25 Juli 2026).

Tujuan redesign: tampilan berbeda dari presentasi agent sebelumnya yang terlihat "built with Replit" — ingin tampilan yang lebih profesional dan khas PERADI.

---

## MOCKUP YANG SUDAH DIBUAT (di Canvas — belum diimplementasikan)

| ID Canvas | Nama | Karakter |
|---|---|---|
| `peradi-v1-elegant` | Variasi 1 — Elegan Emas | Dark background + gold, premium |
| `peradi-v2-modern` | Variasi 2 — Modern Biru | Navy gelap + cyan, tech-forward |
| `peradi-v3-formal` | Variasi 3 — Formal Merah Putih | Putih + merah, resmi/pemerintahan |
| `peradi-v4-aurora` | Variasi 4 — Aurora Gradient | Gradient teal-oranye, konferensi |

**Status:** Semua masih di mockup sandbox, belum ada yang dipilih untuk diimplementasikan.

---

## ARAH DESAIN YANG DISEPAKATI

### Layout
- **Model:** Full-width Hero Layout seperti **nandp.or.id**
  - Navbar tipis mengambang di atas foto/visual
  - Hero fullscreen memenuhi seluruh layar pertama
  - Teks besar di tengah hero
  - Konten muncul setelah scroll
- **Bukan:** Card-based/mobile-first seperti 4 variasi yang sudah dibuat

### Referensi desain
- **Template Canva:** "White Blue and Orange Modern Conference" (landscape) → gaya aurora gradient
- **Template Canva 2:** Company Profile navy + gold + geometric diamond shapes → warna ini **persis sama** dengan warna PERADI
- **Belum final** — user masih mencari referensi tambahan dari Canva

### Warna (kemungkinan besar)
- Navy gelap (`#0B2D6E`) + Gold/emas (`#C9A227`) → sudah identitas PERADI, cocok dengan template Canva

### Logo
- ✅ **Logo PERADI SAI** (file: `attached_assets/logo-peradi-nobg.png`) — background sudah dihapus, transparan
- File siap pakai di: `attached_assets/logo-peradi-nobg.png`
- Perlu di-copy ke `artifacts/peradi-portal/public/` saat implementasi

### Hero section
- Logo PERADI dengan **animasi** (fade-in / slide-up) menggantikan teks besar "Company Profile"
- Diikuti teks event: "MUSCAB II · 25 Juli 2026" yang muncul bertahap
- Efek: seperti opening website firma hukum internasional

---

## YANG MASIH DITUNGGU (belum bisa coding)

1. **Referensi visual final dari Canva** — user sedang mencari template yang cocok
2. **Foto hero** — pilihan:
   - Foto gedung Grand Inna Medan (venue)
   - Foto suasana hukum/advokat
   - Foto dari user sendiri
3. **Konfirmasi warna final** — navy + gold sudah hampir pasti, tapi menunggu referensi Canva

---

## YANG SUDAH SELESAI & SIAP

| Item | Status |
|---|---|
| Portal fungsional (API + frontend + DB) | ✅ Running |
| Logo tanpa background | ✅ `attached_assets/logo-peradi-nobg.png` |
| 4 mockup variasi di Canvas | ✅ (untuk referensi saja) |
| Keputusan layout: Full-hero | ✅ Disepakati |
| Codegen & DB schema | ✅ Done |
| Admin credentials | ⚠️ Belum di-set (ADMIN_USERNAME/PASSWORD) |

---

## NEXT STEP (saat user kirim referensi Canva)

1. Buat **Variasi 5** — Full-hero layout + logo animasi + warna dari referensi Canva
2. User review di Canvas
3. Kalau cocok → implementasikan ke portal utama (`artifacts/peradi-portal/src/App.tsx` + CSS)
4. Copy logo transparan ke `artifacts/peradi-portal/public/logo-peradi-nobg.png`

---

## CATATAN PERMANEN (tidak boleh dilupakan)

- Footer **"Dikembangkan oleh Irwan, S.H. berkolaborasi dengan Replit © 2026"** TIDAK BOLEH hilang di desain manapun
- Deploy target: **Linode VPS** (bukan Replit Deployments)
- File upload: **local disk** multer (bukan Replit Object Storage)

---

*Rekapan dibuat 3 Juli 2026 — menunggu referensi Canva dari Irwan, S.H. sebelum implementasi dimulai.*
