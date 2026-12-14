# MISP Ops Kit

Kit operativo en español para administrar MISP 2.5.x: arquitectura, eventos, federación, workers/Redis, módulos Python, PHP, API/PyMISP, backups y mantenimiento.

> No es MISP ni sustituye su instalador oficial. Es un repositorio auxiliar. Adapta cada comando a tu versión, distribución, rutas y método de instalación.

## Inicio rápido

```bash
git clone <URL-DE-TU-REPOSITORIO>.git
cd misp-ops-kit
cp .env.example .env
chmod +x scripts/*.sh
./scripts/misp-diagnostics.sh
./scripts/misp-workers-status.sh
```

Backup:
```bash
./scripts/misp-backup.sh
```

Limpieza de logs: primero simulación, después borrado explícito:
```bash
./scripts/misp-log-cleanup.sh --older-than-days 30
./scripts/misp-log-cleanup.sh --older-than-days 30 --apply
```

## Incluye

- `docs/`: arquitectura, eventos, federación, workers/Redis, módulos, API, actualización, mantenimiento, integraciones y novedades oficiales del blog.
- `docs/11-novedades-blog-2026.md`: resumen de MISP 3.0, MispQL, STIX, módulos y zsazsa.
- `docs/12-laboratorio-migracion-misp3.md`: checklist para ensayar migración 2.5 → 3.0.
- `examples/recent-domains.mql`: consulta MispQL de ejemplo (requiere MISP 3.0).
- `scripts/`: diagnóstico, estado de workers, backup y limpieza prudente de logs.
- `examples/`: llamadas REST y ejemplo PyMISP de laboratorio.
- `sql/`: inspección de esquema y ejemplo específico de corrección.
- `assets/`: diagrama de arquitectura aportado.

## Aviso de versiones: MISP 2.5 y MISP 3.0

Este kit nació con procedimientos 2.5.x. El blog oficial anunció MISP 3.0 el 10/12/2026. **No mezcles comandos 2.5 y 3.0**: consulta `docs/11-novedades-blog-2026.md` y `docs/12-laboratorio-migracion-misp3.md`. La migración de base de datos a 3.0 es unidireccional y exige backup restaurable, laboratorio y ventana de mantenimiento.

## Seguridad

- Haz y verifica backup antes de actualizar o tocar esquema.
- No borres eventos, atributos, usuarios ni organizaciones con `DELETE` SQL. Usa la interfaz/API/CLI soportada por la versión.
- No ejecutes `pip install --upgrade -r requirements.txt` a ciegas.
- No subas `.env`, authkeys, contraseñas, `app/Config/config.php`, claves privadas ni datos CTI sensibles.
- Prueba en staging. Comprueba distribución, TLP/PAP y filtros antes de publicar/federar.
- El limpiador solo opera sobre ficheros regulares de directorios autorizados; dry-run por defecto.

## Requisitos orientativos

Linux, Bash, `sudo`, `tar`, `gzip`, `mysqldump` o `mariadb-dump`; para ejemplos Python, Python 3 y PyMISP compatible. Rutas/usuarios por defecto son ejemplos: `/var/www/MISP` y `www-data`.

## Referencias

- https://github.com/MISP/MISP
- https://www.misp-project.org/documentation/
- https://github.com/MISP/PyMISP
- https://github.com/MISP/misp-modules
