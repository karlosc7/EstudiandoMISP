# Dominio, configuración y usuarios

## Cambiar dominio/base URL

En un Apache típico:
1. Actualiza `ServerName` del VirtualHost.
2. Actualiza `MISP.baseurl` en `app/Config/config.php` con la sintaxis de tu versión.
3. Ajusta DNS y certificado TLS.
4. Valida y recarga el servidor web.
5. Revisa URLs de correo, integraciones y servidores remotos.

```bash
sudo apachectl configtest
sudo systemctl reload apache2
```

No hagas reemplazos globales en config.php.

## Cambiar contraseña

Ejemplo CakePHP del material aportado:
```bash
sudo -u www-data /var/www/MISP/app/Console/cake user change_pw <usuario_email> '<NUEVA_PASSWORD>'
```

Confirma con `cake user --help` y la identidad de servicio real. Evita contraseñas en historial de shell, tickets o capturas.

## MySQL/MariaDB

```bash
mysql -u root -p
```

Usa cuentas nominales y permisos mínimos. No modifiques tablas MISP directamente salvo migración/corrección documentada y respaldada.
