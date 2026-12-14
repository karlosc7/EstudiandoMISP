# Novedades oficiales del blog de MISP — diciembre de 2026

**Revisado:** 14 de diciembre de 2026  
**Fuente principal:** https://www.misp-project.org/blog/

Este documento resume novedades publicadas por el proyecto MISP. No sustituye las release notes, la documentación de instalación ni la guía de actualización. Las funciones indicadas para MISP 3.0 no deben asumirse disponibles en 2.5.

## 1. MISP 3.0 ya está publicado — 10/12/2026

MISP 3.0 es un cambio importante en la experiencia de analista. Mantiene el modelo de datos, la API compatible hacia atrás y la sincronización con 2.5, pero introduce nuevas capacidades de investigación:

- **Nueva interfaz Overmind:** pasa a ser la interfaz general; navegación renovada, modo oscuro y temas seleccionables.
- **Nueva página de evento:** resumen, objetos, atributos, informes, correlaciones, historial y cronología.
- **Value Intelligence:** página individual por valor, agregando presencia en eventos, sightings, warninglists, relaciones y resultados de módulos.
- **Analyst Profiles:** perfiles para priorizar señales, fuentes, taxonomías y galaxias según el rol (SOC, respuesta, investigación, fraude, riesgo, etc.).
- **Pivot Explorer:** grafo navegable desde eventos, galaxias, tags y colecciones.
- **Workspace:** espacio de trabajo que reúne eventos, atributos, objetos, valores y resultados de módulos; permite organizarlos en un grafo y convertir selecciones en eventos.
- **MispQL:** lenguaje tipo SQL para búsquedas repetibles.
- **Reglas Push/Pull con previsualización:** constructor de filtros de sincronización que permite ver qué eventos se transferirían.
- **PostgreSQL:** además de MariaDB/MySQL, MISP 3.0 admite PostgreSQL en instalaciones nuevas.

### Requisitos publicados para MISP 3.0

- PHP 8.3 o posterior.
- MariaDB 10.11 o posterior, MySQL 8.4 o posterior, o PostgreSQL 16 o posterior con extensión `pg_trgm`.
- El proyecto recomienda para instalaciones nuevas Ubuntu 24.04/26.04 LTS con instalador oficial; también publica instaladores para Debian 12/13 y un instalador experimental para RHEL 9.

Consulta siempre el artículo y los instaladores oficiales antes de desplegar.

## 2. Aviso crítico: migración 2.5 → 3.0

La actualización de 2.5 a 3.0 es **unidireccional**: después de convertir la base de datos, no se puede volver a arrancar esa misma base con MISP 2.5. La vuelta atrás requiere restaurar un backup previo.

Antes de planificarla:

1. Clona el entorno y ensaya la actualización completa.
2. Haz backup de base de datos, configuración y ficheros necesarios.
3. Comprueba que el backup se puede restaurar.
4. Verifica PHP y motor de base de datos.
5. Comprueba que los background jobs ya funcionan con Supervisor; la guía oficial indica migrar desde CakeResque antes de actualizar.
6. Reserva ventana de mantenimiento y espacio libre: la conversión de atributos puede requerir aproximadamente 3,5 veces el tamaño de la tabla de atributos, incluidos índices.
7. Ejecuta el proceso desde `tmux` o `screen` para que una desconexión SSH no lo interrumpa.

### Comandos destacados por la guía oficial

> No los ejecutes sin leer la guía oficial completa y validar rutas, permisos, versión y backup.

```bash
cd /var/www/MISP
sudo -u www-data git fetch origin
sudo -u www-data git checkout 3.0
sudo -u www-data git submodule update --init --recursive

cd app
sudo -u www-data composer install --no-dev --no-interaction
cd ..

sudo -u www-data venv/bin/pip install -r requirements.txt

sudo -u www-data app/Console/cake Admin migrationStatus
sudo -u www-data app/Console/cake Admin runUpgrade
```

La migración se ejecuta offline, detiene workers, aplica cambios y convierte el almacenamiento de atributos. Tras completarla, reinicia Apache o PHP-FPM según tu instalación y deja que los workers reconstruyan correlaciones.

En Docker, revisa `CORE_RUNNING_TAG`: el artículo indica que `latest` mueve despliegues existentes a 3.0; para permanecer temporalmente en 2.5 menciona fijar `CORE_RUNNING_TAG=v2.5.54`. Comprueba siempre la etiqueta actual publicada antes de fijarla.

## 3. Cambios operativos de MISP 3.0

- Las authkeys avanzadas pasan a ser el único tipo; las claves legacy se convierten durante la actualización.
- Para monitorizar migraciones, deja de comparar `db_version` y utiliza `migrations_pending` y `migrations_failed`.
- Hay cambios de comportamiento en valores que solo difieren por mayúsculas/minúsculas y en correlación CIDR.
- Algunas funciones que aumentan lecturas de base de datos están desactivadas por defecto, como tarjetas emergentes de valor y enriquecimiento automático de Value Intelligence.

## 4. MispQL: búsquedas reproducibles — 26/11/2026

MispQL ofrece una sintaxis tipo SQL para consultar atributos, eventos, objetos, informes, galaxias, tags, organizaciones, colecciones y datos de analista.

Ventajas operativas:

- Una investigación se puede guardar en un fichero `.mql` y volver a ejecutar.
- Puede generar tablas de terminal, JSON, CSV plano o pasar exportaciones nativas de MISP.
- Los filtros se ejecutan en el servidor con los permisos de la cuenta API.
- `--dry-run` permite revisar la petición REST compilada antes de conectarse.
- Puede usarse desde shell o integrarse desde Python.

El artículo señala que el cliente actual requiere Python 3.11 o posterior y que las consultas en vivo necesitan MISP 3.0 con soporte de consultas complejas y permiso de rol **Complex query**. No lo trates como sustituto universal de PyMISP: MispQL es especialmente útil para lectura/consulta; para escrituras sigue usando REST/PyMISP.

Ejemplo de consulta:

```sql
SELECT uuid, event_id, value, Event.info, Tag
FROM attributes
WHERE type = 'domain'
  AND (value = 'example.org' OR value LIKE '%.example.org')
  AND timestamp >= '7d'
ORDER BY id DESC
LIMIT 25 FORMAT table;
```

En el repositorio se incluye `examples/recent-domains.mql` como plantilla de consulta para MISP 3.0.

## 5. MISP-STIX 2026.11.12 — 16/11/2026

La biblioteca `misp-stix` es el componente Python que realiza conversión bidireccional entre MISP y STIX 1.x, 2.0 y 2.1. El artículo anuncia MISP Extensions para STIX 2.1, reemplazando contenido STIX 2.1 personalizado. Es relevante para integraciones, exportaciones e interoperabilidad.

Acciones recomendadas:
- Identifica qué integraciones usan STIX y qué versión de `misp-stix` ejecutan.
- Ensaya importación y exportación con muestras representativas.
- Compara objetos, relaciones, etiquetas y campos personalizados tras la conversión.
- No actualices el paquete Python aislado en producción sin validar las dependencias de la versión MISP instalada.

## 6. MISP Modules v3.1.1 — 25/10/2026

El proyecto anuncia 33 nuevos módulos de expansión, nuevas integraciones con controles de seguridad y automatización, y correcciones en conectores existentes.

Implicaciones:
- Revisar módulos disponibles antes de desarrollar integraciones propias.
- Comprobar claves API, permisos, cuotas y conectividad de cada proveedor.
- Probar módulos con datos controlados y comprobar el resultado antes de incorporarlo a eventos.
- Evitar que enriquecimientos automáticos activen `to_ids` sin revisión.

## 7. zsazsa: lookup de indicadores y creación asistida de eventos — 04/12/2026

El artículo describe dos flujos:

1. **Indicator lookup:** consultar desde un artículo si un indicador ya aparece en instancias MISP; los CVE se consultan en Vulnerability-Lookup.
2. **Extract to MISP event:** transformar un artículo en un borrador de evento estructurado con el Diamond Model (Adversary, Capability, Infrastructure, Victim).

Controles importantes:
- La extracción propone información con referencia al párrafo de origen; el analista revisa y acepta.
- Los indicadores empiezan con `to_ids` desactivado.
- El borrador no se publica ni se distribuye automáticamente.
- Al hacer Push se aplican restricciones TLP/distribución y warninglists del servidor destino.
- La decisión final sigue siendo del analista.

Es una integración externa (zsazsa), no una función que deba suponerse instalada en MISP core.

## 8. Otras versiones 2.5 destacadas

El blog también destaca:

- **2.5.50 (09/10/2026):** hardening de seguridad, mejoras Overmind, TAXII, objetos, grafos de eventos, estadísticas y administración.
- **2.5.48 (01/10/2026):** release centrada en seguridad, exportación XLSX, sincronización, ACL y correlación.
- **2.5.47 (17/09/2026):** endurecimiento de seguridad, nuevo sistema de migraciones, soporte inicial PostgreSQL para instalaciones nuevas y análisis asistido por IA.
- **2.5.46 (10/09/2026):** seguridad, rendimiento, knowledge bases y mejoras Overmind.

Estas versiones son referencias históricas del blog, no una recomendación automática de instalar una versión concreta. Comprueba el release estable y las instrucciones vigentes antes de actualizar.

## 9. Plan de trabajo sugerido para este repositorio

- [ ] Mantener MISP 2.5 documentado como línea separada mientras existan instancias productivas 2.5.
- [ ] Crear un laboratorio MISP 3.0 aislado y probar migración desde una copia.
- [ ] Añadir monitorización de `migrations_pending` y `migrations_failed`.
- [ ] Probar MispQL con una cuenta API de solo lectura y permiso mínimo.
- [ ] Validar conversiones MISP-STIX con datasets de prueba.
- [ ] Evaluar misp-modules v3.1.1 y zsazsa en un entorno controlado.
- [ ] Revisar Push/Pull rules, TLP y sharing groups antes de federar.

## Fuentes oficiales

- Blog: https://www.misp-project.org/blog/
- MISP 3.0 release: https://www.misp-project.org/2026/12/10/misp.3.0.0.released.html
- MispQL: https://www.misp-project.org/2026/11/26/mispql.html
- zsazsa: https://www.misp-project.org/2026/12/04/zsazsa-checking-indicators-and-analysing-threat-events.html
- MISP 2.5.47: https://misp-project.org/2026/09/17/misp.2.5.47.released.html
- Blog releases: https://www.misp-project.org/tags/release/
