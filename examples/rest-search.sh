#!/usr/bin/env bash
set -euo pipefail
: "${MISP_URL:?Define MISP_URL}"
: "${MISP_API_KEY:?Define MISP_API_KEY en el entorno}"
curl --fail --silent --show-error \
  --header "Authorization: ${MISP_API_KEY}" \
  --header "Accept: application/json" \
  --header "Content-Type: application/json" \
  --data '{"returnFormat":"json","type":"ip-dst","tags":["tlp:green"],"last":"7d"}' \
  "${MISP_URL%/}/attributes/restSearch"
