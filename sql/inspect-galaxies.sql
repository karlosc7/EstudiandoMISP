-- Solo lectura: inspecciona el esquema antes de una posible migración.
SHOW CREATE TABLE galaxies;
SELECT COLUMN_NAME, COLUMN_TYPE, IS_NULLABLE, COLUMN_DEFAULT
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'galaxies'
  AND COLUMN_NAME IN ('created', 'modified');
