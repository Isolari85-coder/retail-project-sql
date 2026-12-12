-- ============================================
-- PRE-ENTREGA 2  retail_project
-- Autor: Ignacio Solari
-- Fecha: 8/12/26
-- ============================================
-- INSTRUCCIONES:
-- 1. Crear la base retail_project (ejecutar la línea comentada)
-- 2. Conectarse a retail_project
-- 3. Ejecutar este script completo
-- ============================================

-- 1) CREACIÓN DE LA BASE 
-- CREATE DATABASE retail_project;


-- ============================================
-- 2) TABLA CLIENTES
-- ============================================
CREATE TABLE clientes (
    id          SERIAL PRIMARY KEY,
    nombre      VARCHAR(50) NOT NULL,
    email       VARCHAR(150) NOT NULL,
    edad        INT,
    ciudad      VARCHAR(50),
    fecha_alta  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_clientes_email UNIQUE (email),
    CONSTRAINT chk_clientes_edad CHECK (edad >= 18)
);

-- ============================================
-- 3) DDL — TABLA PRODUCTOS
-- ============================================
CREATE TABLE productos (
    id         SERIAL PRIMARY KEY,
    nombre     VARCHAR(150) NOT NULL,
    precio     DECIMAL(10,2) NOT NULL,
    stock      INT NOT NULL,
    categoria  VARCHAR(50) NOT NULL,
    CONSTRAINT chk_precios CHECK (precio > 0),
    CONSTRAINT chk_stock   CHECK (stock >= 0)
);

-- ============================================
-- 4)  TABLA VENTAS
-- ============================================
CREATE TABLE ventas (
    id              SERIAL PRIMARY KEY,
    cliente_id      INT NOT NULL,
    producto_id     INT NOT NULL,
    fecha_venta     DATE NOT NULL DEFAULT CURRENT_DATE,
    cantidad        INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT ventas_cantidad    CHECK (cantidad > 0),
    CONSTRAINT fk_ventas_cliente  FOREIGN KEY (cliente_id)  REFERENCES clientes(id),
    CONSTRAINT fk_ventas_producto FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- ============================================
-- 5) DML — CARGA INICIAL
-- ============================================
BEGIN;

INSERT INTO clientes (nombre, email, edad, ciudad) VALUES
    ('Ana García',      'ana.garcia@test.com',      28, 'Buenos Aires'),
    ('Bruno López',     'bruno.lopez@test.com',     35, 'Córdoba'),
    ('Carla Fernández', 'carla.fernandez@test.com', 42, 'Rosario'),
    ('Diego Martínez',  'diego.martinez@test.com',  19, 'Mendoza'),
    ('Elena Ruiz',      'elena.ruiz@test.com',      51, 'La Plata');

INSERT INTO productos (nombre, precio, stock, categoria) VALUES
    ('Notebook Lenovo',   850000.00, 15, 'Electrónica'),
    ('Mouse Logitech',     25000.00, 50, 'Electrónica'),
    ('Silla Ergonómica',  180000.00, 10, 'Muebles'),
    ('Escritorio Madera', 320000.00,  8, 'Muebles'),
    ('Auriculares Sony',   95000.00, 25, 'Audio');

INSERT INTO ventas (cliente_id, producto_id, cantidad, precio_unitario) VALUES
    (1, 1, 1, 850000.00),
    (2, 2, 3,  25000.00),
    (3, 3, 2, 180000.00),
    (4, 5, 1,  95000.00),
    (5, 4, 2, 320000.00);

COMMIT;

-- ============================================
-- 6) VERIFICACIÓN
-- ============================================
SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM ventas;

SELECT v.id, c.nombre AS cliente, p.nombre AS producto, v.cantidad
FROM ventas v
JOIN clientes c  ON c.id = v.cliente_id
JOIN productos p ON p.id = v.producto_id
ORDER BY v.id;

-- ============================================
-- 7) PASO D.1 — UPDATE MASIVO POR CATEGORÍA
-- ============================================
-- SELECT previo: ver qué se va a modificar
SELECT id, nombre, precio, categoria
FROM productos
WHERE categoria = 'Electrónica';

-- UPDATE: subir 10% los precios de Electrónica
UPDATE productos
SET precio = precio * 1.10
WHERE categoria = 'Electrónica';

-- Verificación post-UPDATE
SELECT id, nombre, precio, categoria
FROM productos
WHERE categoria = 'Electrónica';

-- ============================================
-- 8) PASO D.2 — DELETE DE UNA VENTA ESPECÍFICA
-- ============================================
-- SELECT previo: identificar la venta a borrar
SELECT *
FROM ventas
WHERE id = 3;

-- DELETE: borrar la venta 3
DELETE FROM ventas
WHERE id = 3;

-- Verificación post-DELETE
SELECT * FROM ventas;
SELECT COUNT(*) AS total_ventas FROM ventas;