# Arquitectura de MISP

![Arquitectura de MISP](../assets/arquitectura-misp.webp)

MISP recopila, almacena, correlaciona y comparte inteligencia sobre amenazas e indicadores de compromiso (IoC).

| Componente | Responsabilidad |
|---|---|
| Web, API y `misp-shell` | Acceso de analistas y automatización |
| Apache/Nginx + PHP/CakePHP | Aplicación y lógica de negocio |
| MySQL/MariaDB | Eventos, atributos, usuarios, organizaciones |
| Redis | Caché y backend de colas según configuración |
| Workers/Resque + Supervisor | Feeds, sincronización, correo y tareas asíncronas |
| `misp-modules` | Servicio Python de importación, exportación, expansión y acciones |
| Almacenamiento | Adjuntos, muestras y ficheros |
| Elasticsearch (si está configurado) | Indexación/búsqueda en despliegues que lo utilizan |
| Servicios externos | Feeds/TAXII, otras instancias, SIEM/SOAR, correo y APIs |

## Flujo

1. El analista crea un evento desde interfaz, API o PyMISP.
2. Añade atributos, objetos, tags y galaxias.
3. MISP correlaciona indicadores según configuración.
4. Al publicar, distribución y reglas determinan qué instancias reciben los datos.
5. Workers procesan tareas; Redis gestiona colas/caché.
6. Los módulos pueden enriquecer, importar o exportar.

## Modelo de datos

- **Evento:** contenedor de un incidente o conjunto coherente de inteligencia.
- **Atributo:** indicador/dato contextual tipado (`ip-dst`, `domain`, `sha256`, `url`).
- **Objeto:** atributos relacionados mediante plantilla.
- **Sighting:** observación de un indicador.
- **Propuesta:** cambio sugerido sobre un evento ajeno.
- **Galaxy/cluster:** contexto de actores, malware, herramientas o técnicas.
- **Taxonomía/tag:** clasificación y restricciones de compartición.

La distribución gobierna el intercambio. Verifica TLP/PAP, distribución del evento, sharing groups y filtros Push/Pull antes de publicar.
