CREATE DATABASE IF NOT EXISTS tienda_aguas;
USE tienda_aguas;

CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

INSERT INTO productos (nombre, descripcion, precio, stock) VALUES
('Bidon Agua Purificada 20L', 'Agua purificada, retornable', 3990, 50),
('Botellon Agua Mineral 12L', 'Agua mineral natural', 3490, 40),
('Pack Botellas 500ml x12', 'Agua sin gas, pack de 12 unidades', 4990, 30),
('Bidon Agua Alcalina 20L', 'Agua alcalina pH 9', 5990, 25),
('Dispensador Frio/Calor', 'Dispensador electrico para bidon', 49990, 10);
