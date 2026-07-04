#!/usr/bin/env bash
# =============================================================================
# deploy.sh — Deploy / Update Portal MUSCAB II dari GitHub ke Linode
# Jalankan dari direktori aplikasi: bash deploy/deploy.sh
# =============================================================================
set -euo pipefail

APP_DIR="/var/www/peradi"
ENV_FILE="${APP_DIR}/.env"
PM2_APP="peradi-api"

echo "========================================"
echo " Deploy Portal MUSCAB II PERADI SAI Medan"
echo " $(date '+%Y-%m-%d %H:%M:%S')"
echo "========================================"

cd ${APP_DIR}

# ── Load env ──────────────────────────────────────────────────────────────────
if [ ! -f "${ENV_FILE}" ]; then
  echo "ERROR: File .env tidak ditemukan di ${ENV_FILE}"
  echo "Jalankan setup-server.sh terlebih dahulu."
  exit 1
fi
set -a; source ${ENV_FILE}; set +a

# ── 1. Pull latest dari GitHub ─────────────────────────────────────────────────
echo "[1/6] Pull latest dari GitHub..."
git fetch origin main
git reset --hard origin/main
echo "  Commit: $(git log -1 --format='%h %s')"

# ── 2. Install dependencies ───────────────────────────────────────────────────
echo "[2/6] Install dependencies..."
pnpm install --frozen-lockfile

# ── 3. Build semua packages ───────────────────────────────────────────────────
echo "[3/6] Build libs dan frontend..."
pnpm run typecheck:libs
pnpm --filter @workspace/api-server run build
pnpm --filter @workspace/peradi-portal run build
echo "  Build selesai."

# ── 4. Push DB schema ─────────────────────────────────────────────────────────
echo "[4/6] Push schema database..."
pnpm --filter @workspace/db run push
echo "  Schema OK."

# ── 5. Pastikan folder uploads ada ───────────────────────────────────────────
echo "[5/6] Setup folder uploads..."
mkdir -p ${APP_DIR}/artifacts/api-server/uploads
chmod 755 ${APP_DIR}/artifacts/api-server/uploads

# ── 6. Restart PM2 ───────────────────────────────────────────────────────────
echo "[6/6] Restart PM2..."
if pm2 list | grep -q "${PM2_APP}"; then
  pm2 restart ${PM2_APP}
else
  pm2 start ${APP_DIR}/deploy/ecosystem.config.cjs
fi
pm2 save

echo ""
echo "========================================"
echo " DEPLOY SELESAI!"
echo " Status: $(pm2 list | grep ${PM2_APP} | awk '{print $10}')"
echo "========================================"
pm2 status ${PM2_APP}
