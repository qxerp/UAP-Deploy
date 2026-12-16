#!/usr/bin/env bash
set -euo pipefail

# Package a self-contained UAP Lite portable bundle (single Go binary + UAP-Web static files + seed).
# Usage:
#   ./build-lite.sh [--server ../UAP-Server] [--web ../UAP-Web] [--os linux] [--arch amd64] [--version 1.0.0]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEPLOY_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

SERVER_DIR="${DEPLOY_ROOT}/../UAP-Server"
WEB_DIR="${DEPLOY_ROOT}/../UAP-Web"
TARGET_OS="$(go env GOOS)"
TARGET_ARCH="$(go env GOARCH)"
VERSION="1.0.0"
SKIP_WEB=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --server) SERVER_DIR="$2"; shift 2 ;;
    --web) WEB_DIR="$2"; shift 2 ;;
    --os) TARGET_OS="$2"; shift 2 ;;
    --arch) TARGET_ARCH="$2"; shift 2 ;;
    --version) VERSION="$2"; shift 2 ;;
    --skip-web) SKIP_WEB=1; shift ;;
    *) echo "Unknown argument: $1" >&2; exit 2 ;;
  esac
done

OUT_NAME="uap-lite-${VERSION}-${TARGET_OS}-${TARGET_ARCH}"
STAGE_DIR="${DEPLOY_ROOT}/dist/${OUT_NAME}"
rm -rf "${STAGE_DIR}"
mkdir -p "${STAGE_DIR}/config" "${STAGE_DIR}/seed" "${STAGE_DIR}/web" "${STAGE_DIR}/data/files" "${STAGE_DIR}/data/keys"

echo "==> [1/3] Building UAP-Server (${TARGET_OS}/${TARGET_ARCH})..."
BIN_NAME="uap-server"
[[ "${TARGET_OS}" == "windows" ]] && BIN_NAME="uap-server.exe"
(
  cd "${SERVER_DIR}"
  CGO_ENABLED=0 GOOS="${TARGET_OS}" GOARCH="${TARGET_ARCH}" \
    go build -trimpath -ldflags="-s -w" -o "${STAGE_DIR}/${BIN_NAME}" ./cmd/server
)

if [[ "${SKIP_WEB}" -eq 0 ]]; then
  echo "==> [2/3] Building UAP-Web production bundle..."
  (
    cd "${WEB_DIR}"
    if [[ ! -d node_modules ]]; then
      npm ci
    fi
    npm run release
    npx cross-env NODE_ENV=production API_SERVER=/wwwapi/ WEBPACK_PUBLIC_PATH=/dist/pack/ npx gulp generate-mainweb
    npx gulp copy
  )
  cp -R "${WEB_DIR}/build/dist" "${STAGE_DIR}/web/"
  [[ -d "${WEB_DIR}/build/files" ]] && cp -R "${WEB_DIR}/build/files" "${STAGE_DIR}/web/"
  [[ -d "${WEB_DIR}/build/pdf" ]] && cp -R "${WEB_DIR}/build/pdf" "${STAGE_DIR}/web/"
else
  echo "==> [2/3] Skipping UAP-Web build (--skip-web)."
fi

echo "==> [3/3] Assembling portable package..."
cp "${SCRIPT_DIR}/config.yaml" "${STAGE_DIR}/config/config.yaml"
cp "${SCRIPT_DIR}/start.sh" "${STAGE_DIR}/start.sh"
cp "${SCRIPT_DIR}/start.bat" "${STAGE_DIR}/start.bat"
chmod +x "${STAGE_DIR}/start.sh"
cp "${DEPLOY_ROOT}/seed/qxerp-seed.archive" "${STAGE_DIR}/seed/"

ARCHIVE_PATH="${DEPLOY_ROOT}/dist/${OUT_NAME}.tar.gz"
tar -C "${DEPLOY_ROOT}/dist" -czf "${ARCHIVE_PATH}" "${OUT_NAME}"
echo "Done: ${ARCHIVE_PATH}"
