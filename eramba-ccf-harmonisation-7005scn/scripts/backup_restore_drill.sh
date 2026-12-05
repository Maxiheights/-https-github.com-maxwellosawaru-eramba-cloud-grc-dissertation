#!/usr/bin/env bash
# ==============================================================================
# Disaster Recovery Snapshot & Verification Script (TC-08)
# ==============================================================================
set -euo pipefail

cd "$(dirname "$0")/../infrastructure"
source .env

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="/tmp/eramba_grc_snapshot_${TIMESTAMP}.sql"

echo "[1/2] Exporting consistent InnoDB database snapshot..."
START_TIME=$(date +%s)
docker exec eramba-mysql mysqldump --single-transaction -u root -p"${DB_ROOT_PASSWORD}" "${DB_NAME:-eramba_grc}" > "${BACKUP_FILE}"
END_TIME=$(date +%s)

DURATION=$((END_TIME - START_TIME))
SIZE=$(du -h "${BACKUP_FILE}" | cut -f1)
echo "[2/2] Snapshot complete: ${BACKUP_FILE} (${SIZE}) generated in ${DURATION}s."
echo "Note: Remove temporary backup file after verification to maintain clean host storage."
