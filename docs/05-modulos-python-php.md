# Módulos Python, PHP y dependencias

## `misp-modules`

Servicio Python separado con módulos:

- **Expansion:** enriquecimiento de IP, dominio, hash y URL (VirusTotal, Shodan, passive DNS, WHOIS, GeoIP, Censys, según módulos y claves disponibles).
- **Import:** lectura de formatos/documentos como `.eml`, PDF u OpenIOC, según compatibilidad.
- **Export:** conversiones y formatos adicionales.
- **Action:** automatizaciones externas, por ejemplo notificaciones.

Configura desde **Server Settings → Plugin settings**. Las API keys deben tener permisos mínimos y cuotas controladas.

## Inspeccionar Python/STIX

```bash
sudo -u www-data /var/www/MISP/venv/bin/python --version
sudo -u www-data /var/www/MISP/venv/bin/pip show misp-stix
sudo -u www-data /var/www/MISP/venv/bin/pip list | grep -Ei 'stix|taxii|cybox|mixbox'
```

Si confirmaste el virtualenv y compatibilidad:
```bash
sudo -u www-data /var/www/MISP/venv/bin/pip install --upgrade misp-stix
```

Verifica después versión, logs y Diagnostics. No actualices todos los requirements a ciegas.

## PHP/CakePHP

```bash
php -v
php -m
sudo -u www-data php /var/www/MISP/app/Console/cake --help
```

Comprueba versión PHP y extensiones exigidas por la versión exacta de MISP. No cambies PHP en producción sin validar compatibilidad.

## Servicio misp-modules

```bash
systemctl list-units --type=service | grep -i misp
systemctl status misp-modules
journalctl -u misp-modules -n 200 --no-pager
```

El nombre de unidad y puerto dependen del despliegue; 6666 es habitual en algunas instalaciones, pero confirma la configuración real.
