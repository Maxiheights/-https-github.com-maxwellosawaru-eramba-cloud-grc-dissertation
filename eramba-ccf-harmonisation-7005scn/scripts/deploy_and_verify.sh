#!/usr/bin/env bash
# ==============================================================================
# Automated Deployment & TC-01 Network Isolation Verification Script
# ==============================================================================
set -euo pipefail

cd "$(dirname "$0")/../infrastructure"

if [ ! -f .env ]; then
  echo "[ERROR] infrastructure/.env not found. Copy .env.example and set secrets first."
  exit 1
fi

echo "[1/3] Starting containerised Eramba GRC stack..."
docker compose up -d

echo "[2/3] Checking container health states..."
docker compose ps

echo "[3/3] Verifying TC-01 port bindings (MySQL 3306 & Redis 6379 must NOT be exposed externally)..."
if ss -tuln | grep -E ':(3306|6379)\s' | grep -v '127.0.0.1'; then
  echo "[FAIL] Database or Redis port exposed on external interface!"
  exit 1
else
  echo "[PASS] TC-01 Verified: Database and Redis are isolated on internal Docker bridge network."
fi
