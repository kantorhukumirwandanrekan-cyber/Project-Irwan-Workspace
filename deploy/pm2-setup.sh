#!/usr/bin/env bash
# =============================================================================
# pm2-setup.sh — Setup PM2 startup + log directory (jalankan sekali setelah
# setup-server.sh, sebelum deploy.sh pertama kali)
# =============================================================================
set -euo pipefail

echo "[PM2 Setup] Buat folder log..."
mkdir -p /var/log/peradi
chown peradi:peradi /var/log/peradi 2>/dev/null || true

echo "[PM2 Setup] Install dotenv untuk ecosystem config..."
cd /var/www/peradi && npm install --save-dev dotenv 2>/dev/null || true

echo "[PM2 Setup] Setup PM2 startup on boot..."
pm2 startup systemd -u root --hp /root
echo ""
echo "Jalankan perintah di atas (pm2 startup output) jika ada, lalu:"
echo "  bash /var/www/peradi/deploy/deploy.sh"
