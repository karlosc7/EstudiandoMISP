#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/_common.sh"
require_cmd supervisorctl
echo "== Supervisor =="; sudo supervisorctl status
echo "== Redis =="
command -v redis-cli >/dev/null 2>&1 && redis-cli ping || echo "redis-cli no instalado"
echo "== Logs recientes =="
logdir="${MISP_ROOT}/app/tmp/logs"
if [[ -d "$logdir" ]]; then
  find "$logdir" -maxdepth 1 -type f -name 'resque-worker-*.log' -printf '%TY-%Tm-%Td %TH:%TM %p\n' | sort | tail -n 20
else
  echo "No existe $logdir"
fi
echo "Para reiniciar, identifica primero el grupo real: sudo supervisorctl restart <grupo>:*"
