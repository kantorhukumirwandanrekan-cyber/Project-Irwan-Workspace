#!/usr/bin/env bash
# =============================================================================
# setup-server.sh — Setup awal Linode VPS untuk Portal MUSCAB II PERADI SAI Medan
# Jalankan SEKALI di server baru sebagai root: bash deploy/setup-server.sh
# =============================================================================
set -euo pipefail

REPO_URL="https://github.com/irwxx1/Entityhub-Agent12.git"
APP_DIR="/var/www/peradi"
APP_USER="peradi"
NODE_VERSION="22"

echo "========================================"
echo " Setup Portal MUSCAB II PERADI SAI Medan"
echo "========================================"

# ── 1. System update ─────────────────────────────────────────────────────────
echo "[1/9] Update system packages..."
apt-get update -qq && apt-get upgrade -y -qq

# ── 2. Install dependencies ───────────────────────────────────────────────────
echo "[2/9] Install curl, git, nginx, certbot..."
apt-get install -y -qq curl git nginx certbot python3-certbot-nginx ufw

# ── 3. Node.js via NodeSource ─────────────────────────────────────────────────
echo "[3/9] Install Node.js ${NODE_VERSION}..."
curl -fsSL https://deb.nodesource.com/setup_${NODE_VERSION}.x | bash -
apt-get install -y -qq nodejs

# ── 4. pnpm + pm2 ────────────────────────────────────────────────────────────
echo "[4/9] Install pnpm dan PM2..."
npm install -g pnpm@latest pm2

# ── 5. PostgreSQL ─────────────────────────────────────────────────────────────
echo "[5/9] Install dan konfigurasi PostgreSQL..."
apt-get install -y -qq postgresql postgresql-contrib
systemctl start postgresql
systemctl enable postgresql

# Buat user & database
DB_PASS=$(openssl rand -base64 24)
sudo -u postgres psql -c "CREATE USER ${APP_USER} WITH PASSWORD '${DB_PASS}';" 2>/dev/null || true
sudo -u postgres psql -c "CREATE DATABASE peradi_muscab OWNER ${APP_USER};" 2>/dev/null || true
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE peradi_muscab TO ${APP_USER};" 2>/dev/null || true

echo ""
echo "  !! SIMPAN KREDENSIAL DATABASE INI !!"
echo "  DB_USER: ${APP_USER}"
echo "  DB_PASS: ${DB_PASS}"
echo "  DB_NAME: peradi_muscab"
echo "  DATABASE_URL: postgresql://${APP_USER}:${DB_PASS}@localhost:5432/peradi_muscab"
echo ""

# ── 6. App user + direktori ───────────────────────────────────────────────────
echo "[6/9] Setup user dan direktori aplikasi..."
id -u ${APP_USER} &>/dev/null || useradd -m -s /bin/bash ${APP_USER}
mkdir -p ${APP_DIR}
chown ${APP_USER}:${APP_USER} ${APP_DIR}

# ── 7. Clone repo ─────────────────────────────────────────────────────────────
echo "[7/9] Clone repository dari GitHub..."
if [ -d "${APP_DIR}/.git" ]; then
  echo "  Repo sudah ada, skip clone."
else
  git clone ${REPO_URL} ${APP_DIR}
  chown -R ${APP_USER}:${APP_USER} ${APP_DIR}
fi

# ── 8. Buat .env ─────────────────────────────────────────────────────────────
echo "[8/9] Buat file .env..."
SESSION_SECRET=$(openssl rand -base64 32)
cat > ${APP_DIR}/.env << EOF
DATABASE_URL=postgresql://${APP_USER}:${DB_PASS}@localhost:5432/peradi_muscab
SESSION_SECRET=${SESSION_SECRET}
NODE_ENV=production
PORT=8080
ADMIN_USERNAME=admin
ADMIN_PASSWORD=$(openssl rand -base64 16)
# Opsional: token Fonnte untuk notifikasi WhatsApp
# Daftar di https://fonnte.com, sambungkan nomor WA, lalu isi token di bawah
FONNTE_API_KEY=
EOF
chown ${APP_USER}:${APP_USER} ${APP_DIR}/.env
chmod 600 ${APP_DIR}/.env

echo ""
echo "  !! SIMPAN ADMIN CREDENTIALS !!"
grep "ADMIN_" ${APP_DIR}/.env
echo ""

# ── 9. Firewall ───────────────────────────────────────────────────────────────
echo "[9/9] Konfigurasi firewall..."
ufw allow ssh
ufw allow 'Nginx Full'
ufw --force enable

echo ""
echo "========================================"
echo " SETUP SELESAI!"
echo "========================================"
echo " Langkah selanjutnya:"
echo " 1. Edit ${APP_DIR}/.env sesuai kebutuhan"
echo " 2. Salin nginx.conf: cp ${APP_DIR}/deploy/nginx.conf /etc/nginx/sites-available/peradi"
echo " 3. Edit domain di nginx.conf, lalu:"
echo "    ln -s /etc/nginx/sites-available/peradi /etc/nginx/sites-enabled/"
echo "    nginx -t && systemctl reload nginx"
echo " 4. Jalankan: bash ${APP_DIR}/deploy/deploy.sh"
echo " 5. SSL: certbot --nginx -d yourdomain.com"
echo "========================================"
