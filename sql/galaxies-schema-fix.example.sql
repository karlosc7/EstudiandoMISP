-- EJEMPLO ESPECÍFICO, NO UNIVERSAL. Ejecutar solo tras backup y revisión.
ALTER TABLE galaxies
  MODIFY created DATETIME NOT NULL,
  MODIFY modified DATETIME NOT NULL;
SHOW CREATE TABLE galaxies;
-- Después, sigue la migración oficial de la versión MISP instalada.
