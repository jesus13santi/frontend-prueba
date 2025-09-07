-- Tabla de usuarios
CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  precirif VARCHAR(1),
  cirif VARCHAR(20),
  mail VARCHAR(100) UNIQUE NOT NULL
);

-- Tabla de planes (catálogo de planes)
CREATE TABLE planes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion TEXT,
  precio DECIMAL(10,2) NOT NULL,
  datos_incluidos INT,       -- en MB
  tipo_datos VARCHAR(3),     -- MB
  minutos_incluidos INT,
  sms_incluidos INT,
  plataforma ENUM('prepago', 'postpago') NOT NULL
);

-- Tabla de cupos (líneas de usuario + plan asociado)
CREATE TABLE cupos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT NOT NULL,
  numero_movil VARCHAR(11) UNIQUE NOT NULL,
  saldo DECIMAL(10,2),
  sms_disponibles INTEGER,
  minutos_disponibles DECIMAL(10,2),
  datos DECIMAL(10,2),      -- en MB
  tipo_datos VARCHAR(3),     -- MB
  plataforma ENUM('prepago', 'postpago'),
  plan_id INT,
  fecha_corte DATE,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
  FOREIGN KEY (plan_id) REFERENCES planes(id)
);

-- Tabla de recargas (historial por cupo)
CREATE TABLE recargas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cupo_id INT NOT NULL,
  monto DECIMAL(10,2) NOT NULL,
  fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (cupo_id) REFERENCES cupos(id)
);

-- Datos iniciales
INSERT INTO usuarios (nombre, precirif, cirif, mail) VALUES
('Juan Perez', 'V', '12345678', 'juan.perez@test.com'),
('Maria Lopez', 'V', '98765432', 'maria.lopez@test.com'),
('Empresa XYZ C.A.', 'J', '301112223', 'contacto@xyz.com');

INSERT INTO planes (nombre, descripcion, precio, datos_incluidos, tipo_datos, minutos_incluidos, sms_incluidos, plataforma) VALUES
('Plan Basico', 'Incluye 2048MB, 100 minutos y 50 SMS', 5.00, 2048, 'MB', 100, 50, 'prepago'),
('Plan Plus', 'Incluye 10240MB, 500 minutos y 200 SMS', 15.00, 10240, 'MB', 500, 200, 'prepago'),
('Plan Premium', 'Incluye 20480MB, 1000 min y SMS ilimitados', 25.00, 20480, 'MB', 1000, 9999, 'postpago'),
('Plan Corporativo', 'Incluye 51200MB, 5000 min y 2000 SMS', 50.00, 51200, 'MB', 5000, 2000, 'postpago');

-- Cupos de ejemplo
INSERT INTO cupos (usuario_id, numero_movil, saldo, sms_disponibles, minutos_disponibles, datos, tipo_datos, plataforma, plan_id, fecha_corte) VALUES
(1, '04141234567', 120.50, 30, 80, 6144, 'MB', 'prepago', 2, '2025-09-30'), -- Juan, Plan Plus
(1, '04241234567', 0.00, 900, 800, 15360, 'MB', 'postpago', 3, '2025-09-15'), -- Juan, Plan Premium
(2, '04161234567', 50.00, 20, 90, 2048, 'MB', 'prepago', 1, '2025-09-28'), -- María, Plan Básico
(3, '04121234567', 200.00, 1800, 4000, 51200, 'MB', 'postpago', 4, '2025-09-10'); -- Empresa XYZ, Corporativo

-- Recargas de ejemplo
INSERT INTO recargas (cupo_id, monto, fecha) VALUES
(1, 10.00, '2025-09-01 10:00:00'),
(1, 20.00, '2025-09-03 14:30:00'),
(2, 50.00, '2025-08-30 09:00:00'),
(3, 5.00, '2025-09-02 09:15:00'),
(4, 100.00, '2025-08-25 12:45:00');
