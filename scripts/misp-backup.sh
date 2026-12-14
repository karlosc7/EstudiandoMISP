#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/_common.sh"
require_cmd tar; require_cmd gzip
if ! command -v mariadb-dump >/dev/null 2>&1 && ! command -v mysqldump >/dev/null 2>&1; then
  echo "Necesitas mariadb-dump o mysqldump" >&2; exit 1
fi
[[ -d "${MISP_ROOT}/app/Config" ]] || { echo "No existe ${MISP_ROOT}/app/Config; revisa MISP_ROOT" >&2; exit 1; }
mkdir -p "$BACKUP_DIR"; chmod 700 "$BACKUP_DIR"
stamp="$(date +%Y%m%d-%H%M%S)"; out="${BACKUP_DIR}/misp-${stamp}"
mkdir -m 700 "$out"
dump_cmd="$(command -v mariadb-dump || command -v mysqldump)"
echo "Dump de ${DB_NAME} con usuario ${DB_USER}; contraseña interactiva."
"$dump_cmd" --single-transaction --routines --triggers -u "$DB_USER" -p "$DB_NAME" | gzip > "${out}/database.sql.gz"
tar -czf "${out}/config.tar.gz" -C "$MISP_ROOT" app/Config
if [[ -d "${MISP_ROOT}/app/files" ]]; then
  read -r -p "¿Incluir app/files (puede ser grande y sensible)? [s/N] " answer
  [[ "$answer" =~ ^[sS]$ ]] && tar -czf "${out}/files.tar.gz" -C "$MISP_ROOT" app/files
fi
chmod -R go-rwx "$out"
(cd "$out" && sha256sum ./* > SHA256SUMS)
echo "Backup: $out"
echo "Cópialo fuera del servidor y prueba una restauración."
