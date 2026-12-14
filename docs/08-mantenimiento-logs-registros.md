# Mantenimiento, registros y limpieza

## No todo es un log

- Logs de aplicación/sistema: ficheros de diagnóstico.
- Audit logs: trazabilidad administrativa.
- Jobs/colas: tareas en curso o fallidas.
- Eventos/atributos/sightings: inteligencia CTI, no logs.
- Usuarios/organizaciones/servidores remotos: objetos administrativos.

## Limpieza de logs

El script `scripts/misp-log-cleanup.sh` solo considera ficheros regulares dentro de directorios incluidos en `LOG_DIRS`. Dry-run por defecto; `--apply` habilita borrado. No sigue enlaces simbólicos ni elimina directorios.

Para rotación recurrente, prefiere `logrotate`. Revisa retención legal, investigaciones forenses y política de la organización.

## Borrado de eventos y otros registros MISP

No se incluye un script SQL de borrado. Las tablas tienen relaciones y lógica de aplicación; borrar filas directamente puede dejar referencias huérfanas y destruir evidencia.

Procedimiento: define alcance y autorización, archiva lo necesario, usa interfaz/API/CLI oficial de tu versión, revisa efectos federados y conserva auditoría.

## Esquema `galaxies`

Corrección concreta aportada para un esquema donde `created` y `modified` tenían DEFAULT implícito:
```sql
ALTER TABLE galaxies
  MODIFY created DATETIME NOT NULL,
  MODIFY modified DATETIME NOT NULL;
```

No es una migración universal. Antes: backup, `SHOW CREATE TABLE galaxies;`, revisión del esquema y aprobación. Después verifica y sigue la migración oficial de tu versión. Hay consultas de inspección en `sql/inspect-galaxies.sql`.
