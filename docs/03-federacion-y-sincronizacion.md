# Federación y sincronización

## Conceptos

Una federación conecta instancias MISP independientes. Cada organización conserva el control de su instancia y comparte solo la inteligencia permitida.

- **Pull:** trae eventos remotos a la instancia local.
- **Push:** envía eventos locales a la remota.
- **Sync user:** usuario remoto con rol/permisos adecuados.
- **Sharing groups:** compartir con organizaciones concretas.
- **Filtros:** limitar por organización, tags y criterios disponibles.
- **Sightings/galaxias:** pueden sincronizarse si la versión y configuración lo permiten.

## Alta de servidor remoto

1. En **Sync Actions → Add Server**, introduce la URL base.
2. Crea una cuenta remota específica con rol de sincronización y authkey dedicada.
3. Configura organización local/remota, TLS y opciones Pull/Push.
4. Configura filtros y dirección según el acuerdo de intercambio.
5. Ejecuta **Test connection** antes de activar.
6. Prueba con eventos no sensibles y valida qué llega a cada lado.
7. Documenta propietario, propósito, contacto, fecha de revisión y revocación.

## Reglas críticas

- Un evento restringido a la organización no debe salir de ella.
- No asumas que una conexión de confianza permite ignorar la distribución.
- Revisa redistribución y reducción de distribución según versión/configuración.
- No compartas authkeys entre personas o integraciones.
- Usa TLS validado. Self-signed requiere decisión consciente y verificación segura.
- Evita ciclos Push/Pull sin entender la topología.

## Troubleshooting

Comprueba DNS/TLS/HTTP, URL base, permisos del usuario Sync, authkey, filtros, sharing groups, distribución, workers `default`, Redis y logs.

## Retirada

Deshabilita sincronización, revoca authkey, elimina/inhabilita la conexión según política y conserva auditoría. No borres automáticamente los eventos recibidos.
