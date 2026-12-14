#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/_common.sh"
echo "== Diagnóstico MISP (solo lectura) =="
echo "Fecha: $(date -Is) | Host: $(hostname -f 2>/dev/null || hostname)"
echo "MISP_ROOT: $MISP_ROOT"
if [[ -d "$MISP_ROOT" ]]; then
  echo "[OK] Directorio existe"
  if git -C "$MISP_ROOT" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    sudo -u "$WEB_USER" git -C "$MISP_ROOT" describe --tags --always 2>/dev/null || true
    sudo -u "$WEB_USER" git -C "$MISP_ROOT" status --short 2>/dev/null || true
  else
    echo "[INFO] No parece instalación Git"
  fi
else
  echo "[WARN] No existe MISP_ROOT"
fi
for c in php composer mysql mariadb-dump mysqldump redis-cli supervisorctl; do
  command -v "$c" >/dev/null 2>&1 && echo "[OK] $c: $(command -v "$c")" || echo "[--] $c: no encontrado"
done
command -v php >/dev/null 2>&1 && php -v | head -n 1
command -v redis-cli >/dev/null 2>&1 && echo "Redis: $(redis-cli ping 2>&1 || true)"
command -v supervisorctl >/dev/null 2>&1 && sudo supervisorctl status 2>&1 || true
if command -v systemctl >/dev/null 2>&1; then
  systemctl is-active "${WEB_SERVICE:-apache2}" 2>/dev/null || true
  systemctl is-active redis-server 2>/dev/null || true
fi
echo "Revisa también Administration -> Server Settings -> Diagnostics."
