CREATE TABLE IF NOT EXISTS productos (
  id_producto INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion TEXT,
  categoria ENUM('Herramienta','Material','Maquinaria') NOT NULL,
  precio DECIMAL(12,2) NOT NULL,
  stock INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO productos (nombre, descripcion, categoria, precio, stock) VALUES
('Cemento gris 50kg','Saco de cemento','Material',28000.00,500),
('Bloque 12 cm','Bloque de concreto 12 cm','Material',1800.00,3000);
