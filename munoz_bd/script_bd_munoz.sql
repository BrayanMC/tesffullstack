-- ============================================================
--  Script de Base de Datos
--  Rama: munoz_bd
--  Base de datos: bd_munoz
-- ============================================================

-- 1. Crear la base de datos
CREATE DATABASE IF NOT EXISTS bd_munoz
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE bd_munoz;

-- 2. Crear la tabla person
CREATE TABLE IF NOT EXISTS person (
  id              INT          NOT NULL AUTO_INCREMENT,
  nombre          VARCHAR(100) NOT NULL,
  apellido        VARCHAR(100) NOT NULL,
  fechaNacimiento DATE         NOT NULL,
  puesto          VARCHAR(150) NOT NULL,
  sueldo          DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. Crear usuario "conexion" (MySQL no acepta tildes en nombres de usuario)
CREATE USER IF NOT EXISTS 'conexion'@'localhost' IDENTIFIED BY 'Conexion123!';

-- 4. Otorgar todos los permisos sobre bd_munoz al usuario conexion
GRANT ALL PRIVILEGES ON bd_munoz.* TO 'conexion'@'localhost';

FLUSH PRIVILEGES;

-- ============================================================
--  Datos de prueba (opcional)
-- ============================================================
INSERT INTO person (nombre, apellido, fechaNacimiento, puesto, sueldo) VALUES
  ('Juan',  'Pérez',    '1990-05-15', 'Desarrollador Backend',  35000.00),
  ('María', 'González', '1992-11-20', 'Diseñadora UX',          32000.00),
  ('Carlos','Ramírez',  '1988-03-08', 'DevOps Engineer',         40000.00);