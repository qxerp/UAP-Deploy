#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <backup-dir>" >&2
  exit 2
fi

BACKUP_DIR="$1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STACK_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
cd "${STACK_DIR}"
[[ -f .env ]] && source .env

DATA_DIR="${UAP_DATA_DIR:-./data}"

echo "==> Stopping uap-server before restore..."
docker compose stop uap-server

echo "==> Restoring MongoDB..."
docker compose exec -T mongo mongorestore --archive --gzip --drop < "${BACKUP_DIR}/mongo.archive.gz"

echo "==> Restoring LocalFS files and keys..."
mkdir -p "${DATA_DIR}"
tar -C "${DATA_DIR}" -xzf "${BACKUP_DIR}/files.tar.gz"

echo "==> Starting uap-server..."
docker compose start uap-server
echo "Restore complete."
