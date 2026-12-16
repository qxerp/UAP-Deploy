#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STACK_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
cd "${STACK_DIR}"
[[ -f .env ]] && source .env

DATA_DIR="${UAP_DATA_DIR:-./data}"
TS="$(date +%Y%m%d-%H%M%S)"
OUT_DIR="${1:-${STACK_DIR}/backups/uap-backup-${TS}}"
mkdir -p "${OUT_DIR}"

echo "==> Dumping MongoDB..."
docker compose exec -T mongo mongodump --archive --gzip > "${OUT_DIR}/mongo.archive.gz"

echo "==> Archiving LocalFS files and keys..."
tar -C "${DATA_DIR}" -czf "${OUT_DIR}/files.tar.gz" files keys

echo "Backup saved to: ${OUT_DIR}"
