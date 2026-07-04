---
name: PERADI project 3-phase architecture
description: Rencana 3 tahap pembangunan sistem e-Muscab oleh Irwan, S.H. — penting untuk konteks setiap sesi baru
---

# Arsitektur 3 Tahap — Portal MUSCAB II PERADI SAI Medan

## Tahap 1 — Portal Web Publik ✅ SELESAI
Full working system: database + HTML untuk publik.
- Portal web React+Vite dengan semua halaman informasi publik
- Form pendaftaran online (selfie, KTA, bukti transfer) via multer local disk
- Panel admin web multi-role (full_access/registrasi/keuangan/spectator)
- Deploy ke Linode VPS via GitHub Actions

## Tahap 2 — APK Native Peserta ⏳ BELUM DIMULAI
APK native via Capacitor.js, khusus peserta yang sudah dikonfirmasi pembayarannya.
- Dikirimkan ke peserta via email/WhatsApp setelah statusBayar = terverifikasi
- Tampilan sedikit berbeda dari web portal (lebih personal/mobile-first)
- Konten: info acara, status peserta, jadwal, dokumen digital peserta
- Teknis: codebase sama dengan portal web, di-wrap Capacitor → APK Android

**Why:** Peserta dapat APK resmi yang sudah dikurasi — bukan akses web umum. Juga lebih mudah didistribusikan via WA.

## Tahap 3 — APK Admin (Multi-Level Access) ⏳ BELUM DIMULAI
APK khusus admin, tiga level akses:

| Level | Siapa | Akses |
|---|---|---|
| Full Access + Backdoor | Irwan, S.H. SAJA | Semua fitur + edit DB langsung + backdoor tidak bisa dicabut siapapun |
| Panitia Penerimaan Tamu | Panitia meja registrasi | Scan QR/barcode KTA → cocokkan DB peserta terverifikasi → tandai hadir |
| Spectator | Tamu/pemantau | View-only semua fitur |

**Why (Backdoor):** Proteksi strategis Irwan, S.H. — antisipasi pengkhianatan setelah sistem dipresentasikan di rapat. Agar akses utama tetap di tangan pemilik sistem meski ada pihak yang mencoba mengambil alih.

**PENTING:** APK Tahap 3 (khususnya level Full Access) TIDAK dipublikasikan dan TIDAK masuk materi presentasi publik.

**Status web vs APK:**
- Sistem multi-role web sudah ada (full_access/registrasi/keuangan/spectator di AdminPanel.tsx)
- Tahap 3 = versi APK + tambahan scan KTA fisik + backdoor mechanism
- Fitur scan KTA: baca QR/barcode KTA → ekstrak NIA → cek DB → jika terverifikasi → tandai hadir
