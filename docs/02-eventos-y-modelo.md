# Eventos, atributos y objetos

## Crear un evento

En la interfaz: **Event Actions → Add Event**. Completa fecha, distribución, nivel de amenaza, estado de análisis e información. El evento nace sin publicar. Añade atributos/objetos/tags/galaxias, revisa y publica cuando corresponda.

| Campo | Significado |
|---|---|
| Date | Fecha del incidente, no fecha de carga |
| Distribution | Quién puede acceder |
| Threat Level | High, Medium, Low o Undefined |
| Analysis | Initial, Ongoing o Completed |
| Event Info | Título breve y buscable |
| Extends Event | UUID del evento relacionado |
| Tags | Taxonomías, por ejemplo TLP |
| Published | Estado de publicación |

Niveles habituales de distribución: solo organización, comunidad, comunidades conectadas, todas las comunidades o sharing group. Confirma opciones exactas en tu versión.

## Atributos

Tipos habituales: `ip-dst`, `ip-src`, `domain`, `hostname`, `sha256`, `md5`, `url`, `email-src`, `regkey`, `mutex`.

- `to_ids`: si es apropiado para exportación/detección automática.
- `disable_correlation`: evita correlacionar valores genéricos o ruidosos.
- First seen / Last seen: contexto de vigencia.
- Sightings: observaciones del indicador.
- Batch import: carga de listas revisadas.

No marques `to_ids` indiscriminadamente: valida calidad, contexto y falsos positivos.

## Objetos y colaboración

Plantillas como `file`, `domain-ip`, `email`, `network-connection`, `person`, `vulnerability`, `registry-key` y `url` agrupan atributos relacionados. Relaciones como un correo que contiene un fichero permiten reconstruir la cadena de ataque.

Las propuestas permiten sugerir cambios a eventos ajenos. Los event reports admiten narrativa Markdown. Trata las muestras como material potencialmente peligroso y sigue la política de almacenamiento del despliegue.
