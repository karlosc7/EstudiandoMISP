# Integraciones y ecosistema CTI

- **OpenCTI:** grafo de conocimiento de entidades/relaciones; puede intercambiar datos con MISP mediante conectores.
- **TheHive:** gestión de casos y respuesta a incidentes; puede recibir alertas/observables.
- **Cortex:** motor de analizadores y responders para enriquecer observables.
- **OTX / Pulsedive:** fuentes comunitarias/servicios de reputación integrables según condiciones y disponibilidad.
- **STIX/TAXII:** STIX describe inteligencia estructurada; TAXII transporta colecciones.

Antes de integrar: define sistema fuente de verdad, evita bucles/duplicados, mapea TLP/PAP y taxonomías, limita API keys, registra errores y prueba con datos sintéticos.
