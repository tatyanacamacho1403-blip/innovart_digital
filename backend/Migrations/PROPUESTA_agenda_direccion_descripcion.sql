-- Migración no destructiva e idempotente para MySQL/MariaDB.
-- Ejecutar contra la base elegida después de verificar que T_AGENDA existe.
-- Conserva las filas existentes y omite cada columna que ya esté creada.
SET @agenda_schema = DATABASE();

SELECT COUNT(*) INTO @has_age_direccion
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = @agenda_schema
  AND TABLE_NAME = 'T_AGENDA'
  AND COLUMN_NAME = 'AGE_DIRECCION';

SET @agenda_sql = IF(
    @has_age_direccion = 0,
    'ALTER TABLE T_AGENDA ADD COLUMN AGE_DIRECCION VARCHAR(255) NULL',
    'SELECT ''AGE_DIRECCION ya existe'''
);
PREPARE agenda_stmt FROM @agenda_sql;
EXECUTE agenda_stmt;
DEALLOCATE PREPARE agenda_stmt;

SELECT COUNT(*) INTO @has_age_descripcion
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = @agenda_schema
  AND TABLE_NAME = 'T_AGENDA'
  AND COLUMN_NAME = 'AGE_DESCRIPCION';

SET @agenda_sql = IF(
    @has_age_descripcion = 0,
    'ALTER TABLE T_AGENDA ADD COLUMN AGE_DESCRIPCION TEXT NULL',
    'SELECT ''AGE_DESCRIPCION ya existe'''
);
PREPARE agenda_stmt FROM @agenda_sql;
EXECUTE agenda_stmt;
DEALLOCATE PREPARE agenda_stmt;
