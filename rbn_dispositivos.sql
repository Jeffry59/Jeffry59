-- Base de datos inicial para el inventario de RBN OFICIAL
-- Compatible con MySQL 8+ y MariaDB 10.5+

CREATE DATABASE IF NOT EXISTS rbn_oficial
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE rbn_oficial;

CREATE TABLE IF NOT EXISTS categorias (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  descripcion VARCHAR(255) NULL,
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  actualizado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_categorias_nombre (nombre)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS marcas (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  sitio_web VARCHAR(255) NULL,
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  actualizado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_marcas_nombre (nombre)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ubicaciones (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(120) NOT NULL,
  descripcion VARCHAR(255) NULL,
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  actualizado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_ubicaciones_nombre (nombre)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS estados_dispositivo (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(50) NOT NULL,
  descripcion VARCHAR(255) NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_estados_nombre (nombre)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS dispositivos (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(150) NOT NULL,
  categoria_id INT UNSIGNED NULL,
  marca_id INT UNSIGNED NULL,
  modelo VARCHAR(150) NULL,
  numero_serie VARCHAR(150) NULL,
  estado_id INT UNSIGNED NULL,
  ubicacion_id INT UNSIGNED NULL,
  descripcion TEXT NULL,
  precio DECIMAL(12,2) NULL,
  fecha_compra DATE NULL,
  imagen_url VARCHAR(500) NULL,
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  actualizado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_dispositivos_serie (numero_serie),
  KEY idx_dispositivos_categoria (categoria_id),
  KEY idx_dispositivos_marca (marca_id),
  KEY idx_dispositivos_estado (estado_id),
  KEY idx_dispositivos_ubicacion (ubicacion_id),
  CONSTRAINT fk_dispositivos_categoria
    FOREIGN KEY (categoria_id) REFERENCES categorias (id)
    ON UPDATE CASCADE ON DELETE SET NULL,
  CONSTRAINT fk_dispositivos_marca
    FOREIGN KEY (marca_id) REFERENCES marcas (id)
    ON UPDATE CASCADE ON DELETE SET NULL,
  CONSTRAINT fk_dispositivos_estado
    FOREIGN KEY (estado_id) REFERENCES estados_dispositivo (id)
    ON UPDATE CASCADE ON DELETE SET NULL,
  CONSTRAINT fk_dispositivos_ubicacion
    FOREIGN KEY (ubicacion_id) REFERENCES ubicaciones (id)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS historial_dispositivos (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  dispositivo_id BIGINT UNSIGNED NOT NULL,
  estado_anterior_id INT UNSIGNED NULL,
  estado_nuevo_id INT UNSIGNED NULL,
  ubicacion_anterior_id INT UNSIGNED NULL,
  ubicacion_nueva_id INT UNSIGNED NULL,
  nota VARCHAR(500) NULL,
  creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_historial_dispositivo (dispositivo_id),
  CONSTRAINT fk_historial_dispositivo
    FOREIGN KEY (dispositivo_id) REFERENCES dispositivos (id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO estados_dispositivo (nombre, descripcion) VALUES
  ('Disponible', 'Listo para asignar o utilizar'),
  ('Asignado', 'En uso por una persona o área'),
  ('En mantenimiento', 'Requiere reparación o revisión'),
  ('Fuera de servicio', 'No está disponible para uso')
ON DUPLICATE KEY UPDATE descripcion = VALUES(descripcion);

INSERT INTO categorias (nombre, descripcion) VALUES
  ('Equipo de cómputo', 'Computadoras, laptops y similares'),
  ('Telefonía', 'Teléfonos y accesorios'),
  ('Redes', 'Routers, switches y equipo de red'),
  ('Audio y video', 'Pantallas, cámaras y equipo audiovisual'),
  ('Otros', 'Dispositivos no clasificados')
ON DUPLICATE KEY UPDATE descripcion = VALUES(descripcion);
