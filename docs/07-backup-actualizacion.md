# Backup y actualización

## Backup

Incluye como mínimo dump de MySQL/MariaDB y `app/Config/` protegido. Añade `app/files` si la política de recuperación lo requiere. Considera configuración web, Supervisor, Redis y servicios asociados. Prueba restauraciones periódicamente.

El script `scripts/misp-backup.sh` crea dump y archivo de configuración; pregunta si incluir `app/files`. El backup no es válido hasta verificar integridad y restauración.

## Actualización manual por Git

Solo para instalaciones gestionadas por Git, después de leer release notes y hacer backup:
```bash
cd /var/www/MISP
sudo -u www-data git status
sudo -u www-data git describe --tags
sudo -u www-data git fetch --tags
sudo -u www-data git checkout <TAG_VALIDADO>
sudo -u www-data git submodule update --init --recursive
sudo -u www-data composer install --no-dev
sudo -u www-data php app/Console/cake Admin updateDatabase
sudo -u www-data php app/Console/cake Admin updateJSON
sudo -u www-data php app/Console/cake Admin updateGalaxies
sudo -u www-data php app/Console/cake Admin updateTaxonomies
sudo -u www-data php app/Console/cake Admin updateObjectTemplates
sudo -u www-data php app/Console/cake Admin updateWarninglists
```

Confirma comandos/opciones contra la versión exacta. Algunas instalaciones usan `composer.phar` u otro método. No mezcles checkout de tag con pull de rama sin plan.

## Validación posterior

Comprueba tag, Diagnostics, PHP, Redis, workers, módulos, login, API, búsqueda/correlación, feeds y sincronización. Revisa Jobs y logs.

Los números `v2.5.45`, `v2.5.47` y `misp-stix 2026.7.8` proceden de notas de un entorno concreto; no se declaran como versiones actuales ni requisitos universales.
