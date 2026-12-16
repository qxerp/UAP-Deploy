#!/usr/bin/env bash
set -euo pipefail

# Build uap-server and uap-web Docker images from sibling source repositories.
# Optionally export an offline Linux Docker installer bundle with --offline-tar.
# Usage:
#   ./build-images.sh [--server ../../UAP-Server] [--web ../../UAP-Web] [--tag latest] [--offline-tar]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STACK_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
DEPLOY_ROOT="$(cd "${STACK_DIR}/.." && pwd)"

SERVER_DIR="${DEPLOY_ROOT}/../UAP-Server"
WEB_DIR="${DEPLOY_ROOT}/../UAP-Web"
TAG="latest"
MONGO_IMAGE="mongo:7.0"
OFFLINE_TAR=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --server) SERVER_DIR="$2"; shift 2 ;;
    --web) WEB_DIR="$2"; shift 2 ;;
    --tag) TAG="$2"; shift 2 ;;
    --mongo-image) MONGO_IMAGE="$2"; shift 2 ;;
    --offline-tar) OFFLINE_TAR=1; shift ;;
    *) echo "Unknown argument: $1" >&2; exit 2 ;;
  esac
done

echo "==> [1/2] Building uap-server:${TAG} from ${SERVER_DIR}..."
docker build -t "uap-server:${TAG}" "${SERVER_DIR}"

echo "==> [2/2] Building uap-web:${TAG} from ${WEB_DIR}..."
docker build -f "${STACK_DIR}/docker/Dockerfile.web" -t "uap-web:${TAG}" "${WEB_DIR}"

if [[ "${OFFLINE_TAR}" -eq 1 ]]; then
  OUT_NAME="uap-linux-docker-offline-${TAG}"
  STAGE="${DEPLOY_ROOT}/dist/${OUT_NAME}"
  rm -rf "${STAGE}"
  mkdir -p "${STAGE}/linux-docker/images" "${STAGE}/seed"
  cp -R "${STACK_DIR}/docker-compose.yml" "${STACK_DIR}/.env.example" "${STACK_DIR}/config" "${STACK_DIR}/nginx" "${STACK_DIR}/scripts" "${STAGE}/linux-docker/"
  cp "${DEPLOY_ROOT}/seed/qxerp-seed.archive" "${DEPLOY_ROOT}/seed/manifest.json" "${STAGE}/seed/"
  echo "==> Pulling ${MONGO_IMAGE} and exporting images tarball..."
  docker pull "${MONGO_IMAGE}"
  docker save -o "${STAGE}/linux-docker/images/uap-images.tar" "${MONGO_IMAGE}" "uap-server:${TAG}" "uap-web:${TAG}"
  tar -C "${DEPLOY_ROOT}/dist" -czf "${DEPLOY_ROOT}/dist/${OUT_NAME}.tar.gz" "${OUT_NAME}"
  echo "Done: ${DEPLOY_ROOT}/dist/${OUT_NAME}.tar.gz"
fi
