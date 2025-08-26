CREATE DATABASE restaurante;
USE restaurante;

-- Tabla Categoría
CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT,
    encargado VARCHAR(50)
);

-- Tabla Plato
CREATE TABLE plato (
    id_plato INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT,
    dificultad ENUM('Fácil', 'Media', 'Difícil'),
    foto VARCHAR(255),
    precio DECIMAL(10,2),
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

-- Tabla Ingrediente
CREATE TABLE ingrediente (
    id_ingrediente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    cantidad_stock DECIMAL(10,2),
    unidad_medida VARCHAR(20)
);

-- Tabla Receta
CREATE TABLE receta (
    id_plato INT,
    id_ingrediente INT,
    cantidad_requerida DECIMAL(10,2),
    unidad_medida VARCHAR(20),
    PRIMARY KEY (id_plato, id_ingrediente),
    FOREIGN KEY (id_plato) REFERENCES plato(id_plato),
    FOREIGN KEY (id_ingrediente) REFERENCES ingrediente(id_ingrediente)
);

-- Insertar Categorías
INSERT INTO categoria (nombre, descripcion, encargado) VALUES
('Entradas', 'Platos ligeros para comenzar', 'Juan Pérez'),
('Principales', 'Platos fuertes', 'Ana García'),
('Postres', 'Dulces variados', 'Luis Ramírez'),
('Bebidas', 'Bebidas frías y calientes', 'Marta López');

-- Insertar Ingredientes
INSERT INTO ingrediente (nombre, cantidad_stock, unidad_medida) VALUES
('Harina', 5000, 'gramos'),
('Huevo', 300, 'unidades'),
('Azúcar', 2500, 'gramos'),
('Leche', 50, 'litros'),
('Pollo', 30, 'kilos'),
('Arroz', 10000, 'gramos'),
('Tomate', 80, 'unidades'),
('Queso', 10, 'kilos'),
('Pan', 150, 'unidades'),
('Chocolate', 5, 'kilos');

-- Insertar Platos
INSERT INTO plato (nombre, descripcion, dificultad, foto, precio, id_categoria) VALUES
('Arroz con pollo', 'Plato típico con arroz y pollo', 'Media', 'arroz_pollo.jpg', 12.50, 2),
('Tarta de chocolate', 'Postre dulce', 'Difícil', 'tarta_choco.jpg', 5.00, 3),
('Ensalada César', 'Ensalada con pollo y aderezo', 'Fácil', 'ensalada.jpg', 8.00, 1),
('Sopa de tomate', 'Sopa casera de tomate', 'Fácil', 'sopa.jpg', 6.00, 1),
('Pan con queso', 'Entrada rápida', 'Fácil', 'pan_queso.jpg', 4.00, 1),
('Pollo a la plancha', 'Pollo cocinado al grill', 'Media', 'pollo_plancha.jpg', 10.00, 2),
('Batido de chocolate', 'Bebida fría dulce', 'Fácil', 'batido.jpg', 3.50, 4),
('Café', 'Café caliente', 'Fácil', 'cafe.jpg', 2.00, 4),
('Arroz con leche', 'Postre tradicional', 'Media', 'arroz_leche.jpg', 4.50, 3),
('Tostadas con tomate', 'Desayuno típico', 'Fácil', 'tostada.jpg', 3.00, 1);

-- Insertar Recetas
INSERT INTO receta (id_plato, id_ingrediente, cantidad_requerida, unidad_medida) VALUES
(1, 5, 0.5, 'kilos'),
(1, 6, 200, 'gramos'),
(2, 10, 0.5, 'kilos'),
(2, 2, 4, 'unidades'),
(3, 5, 0.3, 'kilos'),
(3, 7, 2, 'unidades'),
(4, 7, 3, 'unidades'),
(5, 9, 2, 'unidades'),
(5, 8, 100, 'gramos'),
(6, 5, 1, 'kilos');
