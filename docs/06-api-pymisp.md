# API REST, PyMISP y exportación

Crea una authkey dedicada por integración, usa HTTPS validado, restringe permisos, rota claves y no las escribas en scripts versionados ni argumentos visibles.

## REST con curl

Ejemplo ilustrativo; adapta endpoint y payload a tu versión:
```bash
curl --fail --silent --show-error \
  -H "Authorization: ${MISP_API_KEY}" \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{"returnFormat":"json","type":"ip-dst","tags":["tlp:green"],"last":"7d"}' \
  "${MISP_URL}/attributes/restSearch"
```

## PyMISP

```bash
python3 -m venv .venv
. .venv/bin/activate
pip install pymisp
```

`examples/pymisp_create_event.py` crea un evento sintético de laboratorio no publicado por defecto.

Según versión y módulos pueden existir exportaciones STIX, CSV, OpenIOC, Suricata, Snort, RPZ, texto plano, YARA y otras. ZeroMQ/Kafka pueden distribuir cambios en tiempo real cuando estén configurados. No des por hecho que todo está habilitado.
