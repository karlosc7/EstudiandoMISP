#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/_common.sh"
days="${LOG_RETENTION_DAYS:-30}"; apply=0
while (($#)); do
  case "$1" in
    --older-than-days) days="${2:?Falta número de días}"; shift 2 ;;
    --apply) apply=1; shift ;;
    -h|--help) echo "Uso: $0 [--older-than-days N] [--apply]"; exit 0 ;;
    *) echo "Argumento desconocido: $1" >&2; exit 2 ;;
  esac
done
[[ "$days" =~ ^[0-9]+$ ]] || { echo "N debe ser entero no negativo" >&2; exit 2; }
IFS=':' read -r -a dirs <<< "$LOG_DIRS"
echo "Retención: ficheros regulares con mtime > ${days} días"
(( apply )) && echo "MODO BORRADO (--apply)" || echo "DRY-RUN: no se borra nada"
for d in "${dirs[@]}"; do
  [[ -n "$d" && -d "$d" ]] || { echo "[SKIP] $d"; continue; }
  while IFS= read -r -d '' f; do
    if (( apply )); then echo "[DELETE] $f"; rm -- "$f"; else echo "[WOULD DELETE] $f"; fi
  done < <(find "$d" -xdev -type f -mtime "+${days}" -print0)
done
echo "No elimina directorios ni sigue enlaces simbólicos. Revisa política de retención."
