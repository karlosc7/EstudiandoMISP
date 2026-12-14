#!/usr/bin/env bash
set -euo pipefail
KIT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ -f "${KIT_DIR}/.env" ]]; then
  set -a
  source "${KIT_DIR}/.env"
  set +a
fi
MISP_ROOT="${MISP_ROOT:-/var/www/MISP}"
WEB_USER="${WEB_USER:-www-data}"
WEB_GROUP="${WEB_GROUP:-www-data}"
DB_NAME="${DB_NAME:-misp}"
DB_USER="${DB_USER:-misp}"
BACKUP_DIR="${BACKUP_DIR:-/var/backups/misp}"
LOG_DIRS="${LOG_DIRS:-${MISP_ROOT}/app/tmp/logs}"
require_cmd() { command -v "$1" >/dev/null 2>&1 || { echo "Falta comando: $1" >&2; exit 1; }; }
