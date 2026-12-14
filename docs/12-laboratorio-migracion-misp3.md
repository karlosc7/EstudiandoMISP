# Guía de laboratorio: evaluar migración a MISP 3.0

Esta guía complementa `docs/11-novedades-blog-2026.md`. No es un instalador automático.

## Advertencia

La conversión 2.5 → 3.0 es unidireccional. La base convertida no puede reutilizarse con 2.5. La reversión consiste en restaurar un backup anterior. Ensaya siempre sobre una copia aislada.

## Checklist previo

- [ ] Inventariar versión, sistema operativo, PHP, DB, tamaño de tablas, integraciones y plugins.
- [ ] Confirmar requisitos de PHP 8.3+ y DB compatible.
- [ ] Confirmar Supervisor como gestor de background jobs; migrar desde CakeResque antes de 3.0.
- [ ] Hacer backup de DB, `app/Config`, ficheros y configuración externa necesaria.
- [ ] Verificar restauración del backup.
- [ ] Disponer de espacio libre suficiente (la conversión de atributos puede requerir ~3.5x el tamaño de la tabla, índices incluidos).
- [ ] Avisar de ventana de mantenimiento y detener automatizaciones externas.
- [ ] Ejecutar desde `tmux`/`screen`.

## Flujo de alto nivel

1. Clonar/restaurar producción en laboratorio.
2. Actualizar dependencias y código a la rama `3.0` siguiendo guía oficial.
3. Consultar `cake Admin migrationStatus`.
4. Ejecutar `cake Admin runUpgrade`.
5. Reiniciar web/PHP-FPM.
6. Esperar reconstrucción de correlaciones y validar Jobs/Workers.
7. Probar API, PyMISP, federación, feeds, módulos, STIX, exportaciones y permisos.
8. Comparar resultados y documentar tiempos/incidencias.
9. Solo entonces decidir ventana de producción.

## Post-upgrade

- Revisar `migrations_pending` y `migrations_failed`.
- Revisar diagnósticos, logs y workers.
- Verificar cuentas API y permisos avanzados.
- Comprobar comportamiento de valores, correlación CIDR y filtros.
- Confirmar que sincronización 2.5/3.0 y sistemas consumidores funcionan según compatibilidad documentada.
- No eliminar el backup de reversión hasta cerrar el periodo de validación.

## Referencia

https://www.misp-project.org/2026/12/10/misp.3.0.0.released.html
