#!/usr/bin/env python3
# Ejemplo de laboratorio: crea un evento sintético NO publicado.
import os
import sys
from pymisp import PyMISP, MISPEvent

url = os.environ.get("MISP_URL")
key = os.environ.get("MISP_API_KEY")
verify = os.environ.get("MISP_VERIFY_TLS", "true").lower() in {"1", "true", "yes"}
if not url or not key:
    sys.exit("Define MISP_URL y MISP_API_KEY en el entorno.")

misp = PyMISP(url, key, ssl=verify)
event = MISPEvent()
event.info = "LAB - evento de prueba PyMISP"
event.distribution = 0
event.threat_level_id = 4
event.analysis = 0
event.add_attribute(
    "domain", "example.invalid",
    category="Network activity", to_ids=False,
    comment="Dato sintético de laboratorio; no es un IoC real."
)
result = misp.add_event(event, pythonify=True)
print(result)
print("Creado sin publicar. Revisa y gestiona el evento desde la interfaz/API oficial.")
