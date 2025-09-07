CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  mail VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE planes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  datos_incluidos VARCHAR(50),
  minutos_incluidos INT,
  sms_incluidos INT
);

CREATE TABLE telefonos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT NOT NULL,
  numero_movil VARCHAR(11) UNIQUE NOT NULL,
  plataforma ENUM('prepago', 'postpago'),
  plan_id INT,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
  FOREIGN KEY (plan_id) REFERENCES planes(id)
);

CREATE TABLE cupos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  telefono_id INT NOT NULL,
  saldo DECIMAL(10,2),
  datos VARCHAR(50),
  FOREIGN KEY (telefono_id) REFERENCES telefonos(id)
);

CREATE TABLE recargas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  telefono_id INT NOT NULL,
  monto DECIMAL(10,2) NOT NULL,
  fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (telefono_id) REFERENCES telefonos(id)
);


-- Usuarios
INSERT INTO usuarios (nombre, mail) VALUES
('Juan Pérez', 'juan@test.com'),
('María López', 'maria@test.com');

-- Planes
INSERT INTO planes (nombre, precio, datos_incluidos, minutos_incluidos, sms_incluidos) VALUES
('Plan Básico', 10.00, '5GB', 300, 100),
('Plan Plus', 15.00, '10GB', 500, 200),
('Plan Premium', 25.00, '20GB', 1000, 500);

-- Teléfonos
INSERT INTO telefonos (usuario_id, numero_movil, plataforma, plan_id) VALUES
(1, '04141234567', 'prepago', 2),
(1, '04241231234', 'prepago', 1),
(2, '04161239876', 'postpago', 3);

-- Cupos
INSERT INTO cupos (telefono_id, saldo, datos) VALUES
(1, 120.50, '6GB'),
(2, 80.00, '3GB'),
(3, 200.00, '15GB');

-- Recargas
INSERT INTO recargas (telefono_id, monto) VALUES
(1, 20.00), (1, 10.00),
(2, 5.00), (2, 15.00),
(3, 25.00), (3, 50.00);
