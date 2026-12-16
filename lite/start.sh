#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${DIR}"

if [[ -z "${QXERP_JWT_SECRET:-}" ]]; then
  SECRET_FILE="${DIR}/data/keys/jwt.secret"
  mkdir -p "${DIR}/data/keys"
  if [[ ! -f "${SECRET_FILE}" ]]; then
    (openssl rand -hex 32 2>/dev/null || head -c 32 /dev/urandom | od -An -tx1 | tr -d ' \n') > "${SECRET_FILE}"
    chmod 600 "${SECRET_FILE}"
  fi
  export QXERP_JWT_SECRET="$(cat "${SECRET_FILE}")"
fi

export QXERP_GO_CONFIG="${QXERP_GO_CONFIG:-${DIR}/config/config.yaml}"
export QXERP_SEED_ARCHIVE="${QXERP_SEED_ARCHIVE:-${DIR}/seed/qxerp-seed.archive}"

echo "Starting UAP Lite on http://localhost:8881 ..."
exec "${DIR}/uap-server"
