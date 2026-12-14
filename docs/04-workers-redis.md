# Workers, Redis y colas

Los workers ejecutan tareas en segundo plano. Redis se utiliza como backend de colas y/o caché según despliegue. Supervisor mantiene procesos vivos.

| Cola | Trabajo típico |
|---|---|
| `default` | Pull/Push, feeds y tareas generales |
| `email` | Notificaciones |
| `cache` | Caché, feeds y exportaciones |
| `prio` | Tareas prioritarias |
| `update` | Tareas asociadas a actualización |

Los nombres/número de procesos pueden variar.

## Comprobaciones

```bash
sudo supervisorctl status
sudo systemctl status redis-server
redis-cli ping
```

Logs de ejemplo:
```bash
sudo tail -n 200 /var/www/MISP/app/tmp/logs/resque-worker-default-1.log
sudo tail -f /var/www/MISP/app/tmp/logs/resque-worker-default-1.log
```

Los logs pueden contener datos sensibles: revísalos antes de compartirlos.

## Reinicio controlado

```bash
sudo supervisorctl restart misp-workers:*
sudo supervisorctl status
```

Usa el nombre real que muestre `supervisorctl status`; no presupongas que el grupo siempre se llama `misp-workers`.

## Worker muerto/tarea atascada

1. Revisa proceso, logs, disco, memoria, Redis y DB.
2. Consulta **Administration → Jobs** y **Administration → Workers**.
3. Identifica cola y tarea afectada.
4. Reinicia solo el proceso/grupo necesario.
5. Verifica progreso y que no se duplicaron operaciones.

No uses `FLUSHALL`/`FLUSHDB` como solución genérica: puede borrar colas/cachés de otras aplicaciones y perder trabajos pendientes.
