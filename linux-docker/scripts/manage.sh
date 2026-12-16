#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STACK_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
cd "${STACK_DIR}"

CMD="${1:-status}"
shift || true

case "${CMD}" in
  start)   docker compose up -d "$@" ;;
  stop)    docker compose down "$@" ;;
  restart) docker compose restart "$@" ;;
  status)  docker compose ps "$@" ;;
  logs)    docker compose logs -f --tail=100 "$@" ;;
  health)
    PORT="${UAP_PORT:-8080}"
    [[ -f .env ]] && source .env && PORT="${UAP_PORT:-8080}"
    curl -fsS "http://127.0.0.1:${PORT}/health/ready" && echo ""
    ;;
  *)
    echo "Usage: $0 {start|stop|restart|status|logs|health}" >&2
    exit 2
    ;;
esac
