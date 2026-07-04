import { logger } from "./logger";

const FONNTE_API = "https://api.fonnte.com/send";

function normalizePhone(hp: string): string {
  const digits = hp.replace(/\D/g, "");
  if (digits.startsWith("62")) return digits;
  if (digits.startsWith("0")) return "62" + digits.slice(1);
  return "62" + digits;
}

export interface WaResult {
  ok: boolean;
  error?: string;
}

async function send(hp: string, message: string): Promise<WaResult> {
  const token = process.env.FONNTE_API_KEY;
  if (!token) {
    logger.warn("FONNTE_API_KEY tidak di-set — notifikasi WA dilewati");
    return { ok: false, error: "FONNTE_API_KEY not set" };
  }

  const target = normalizePhone(hp);
  if (target.length < 10) {
    return { ok: false, error: `Nomor HP tidak valid: ${hp}` };
  }

  try {
    const res = await fetch(FONNTE_API, {
      method: "POST",
      headers: {
        Authorization: token,
        "Content-Type": "application/x-www-form-urlencoded",
      },
      body: new URLSearchParams({ target, message, countryCode: "62" }),
    });

    const body = (await res.json().catch(() => ({}))) as {
      status?: boolean;
      reason?: string;
      message?: string;
    };

    if (!res.ok || body.status === false) {
      const reason = body.reason || body.message || res.statusText;
      logger.warn({ target, reason }, "Fonnte kirim WA gagal");
      return { ok: false, error: reason };
    }

    logger.info({ target }, "WA terkirim via Fonnte");
    return { ok: true };
  } catch (err) {
    logger.error({ err, target }, "Fonnte fetch error");
    return { ok: false, error: String(err) };
  }
}

/* ── Pesan template ─────────────────────────────────────────────────────── */

export async function kirimVerifikasiPembayaran(nama: string, hp: string, nia: string): Promise<WaResult> {
  const pesan = [
    `✅ *Pembayaran Terverifikasi*`,
    ``,
    `Yth. Bapak/Ibu *${nama}* (NIA: ${nia}),`,
    ``,
    `Pembayaran pendaftaran Anda untuk *MUSCAB II DPC PERADI SAI Medan* telah *TERVERIFIKASI*.`,
    ``,
    `📅 Hari-H: *Sabtu, 25 Juli 2026*`,
    `📍 Tempat: Grand Inna Medan, Jl. Balai Kota No.2, Kesawan`,
    ``,
    `Harap hadir tepat waktu dan bawa KTA PERADI yang masih berlaku.`,
    ``,
    `— Panitia MUSCAB II DPC PERADI SAI Medan`,
  ].join("\n");

  return send(hp, pesan);
}

export async function kirimPembayaranDitolak(nama: string, hp: string, nia: string, catatan?: string | null): Promise<WaResult> {
  const pesan = [
    `❌ *Pembayaran Ditolak*`,
    ``,
    `Yth. Bapak/Ibu *${nama}* (NIA: ${nia}),`,
    ``,
    `Maaf, pembayaran pendaftaran Anda untuk *MUSCAB II DPC PERADI SAI Medan* *DITOLAK*.`,
    catatan ? `\n📝 Alasan: ${catatan}` : "",
    ``,
    `Silakan hubungi Sekretariat Panitia untuk informasi lebih lanjut atau lakukan pendaftaran ulang.`,
    ``,
    `— Panitia MUSCAB II DPC PERADI SAI Medan`,
  ].filter(l => l !== "").join("\n");

  return send(hp, pesan);
}

export async function kirimKonfirmasiCheckIn(nama: string, hp: string): Promise<WaResult> {
  const pesan = [
    `📋 *Check-In Berhasil*`,
    ``,
    `Yth. Bapak/Ibu *${nama}*,`,
    ``,
    `Kehadiran Anda di *MUSCAB II DPC PERADI SAI Medan* telah dicatat.`,
    `Selamat mengikuti rangkaian acara hari ini.`,
    ``,
    `— Panitia MUSCAB II DPC PERADI SAI Medan`,
  ].join("\n");

  return send(hp, pesan);
}
