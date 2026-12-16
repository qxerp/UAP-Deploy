#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STACK_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
cd "${STACK_DIR}"

if ! command -v docker >/dev/null 2>&1; then
  echo "ERROR: Docker is not installed. Please install Docker 24+ first." >&2
  exit 1
fi
if ! docker compose version >/dev/null 2>&1; then
  echo "ERROR: Docker Compose v2 plugin is required ('docker compose')." >&2
  exit 1
fi

# Load offline images tarball if present alongside stack directory
if [[ -f "${STACK_DIR}/images/uap-images.tar" ]]; then
  echo "==> Loading offline Docker images from images/uap-images.tar ..."
  docker load -i "${STACK_DIR}/images/uap-images.tar"
fi

if [[ ! -f "${STACK_DIR}/.env" ]]; then
  cp "${STACK_DIR}/.env.example" "${STACK_DIR}/.env"
  SECRET="$(openssl rand -hex 32 2>/dev/null || head -c 32 /dev/urandom | od -An -tx1 | tr -d ' \n')"
  if sed --version >/dev/null 2>&1; then
    sed -i "s|^UAP_JWT_SECRET=.*|UAP_JWT_SECRET=${SECRET}|" "${STACK_DIR}/.env"
  else
    sed -i '' "s|^UAP_JWT_SECRET=.*|UAP_JWT_SECRET=${SECRET}|" "${STACK_DIR}/.env"
  fi
  echo "==> Generated ${STACK_DIR}/.env with a random UAP_JWT_SECRET."
fi

# shellcheck disable=SC1091
source "${STACK_DIR}/.env"
mkdir -p "${UAP_DATA_DIR:-./data}/mongo" "${UAP_DATA_DIR:-./data}/files" "${UAP_DATA_DIR:-./data}/keys"

echo "==> Starting UAP Community stack..."
docker compose up -d

PORT="${UAP_PORT:-8080}"
echo "==> Waiting for UAP-Server readiness..."
for i in $(seq 1 60); do
  if curl -fsS "http://127.0.0.1:${PORT}/health/ready" >/dev/null 2>&1; then
    echo ""
    echo "============================================================"
    echo " UAP Community Edition is ready!"
    echo " Web URL : http://localhost:${PORT}"
    echo " Default : admin / admin123  (change password immediately!)"
    echo "============================================================"
    exit 0
  fi
  sleep 2
done

echo "WARN: Service did not report ready within 120s. Run './scripts/manage.sh logs' to inspect." >&2
exit 1
