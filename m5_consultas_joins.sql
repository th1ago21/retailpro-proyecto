-- Thiago Mioni - Pre-entrega 5
-- SQL Server, usa la base creada en ventas_tech_db.sql

USE Ventas_Tech_DB;
GO

-- Agrego 2 clientes y 1 producto sin ventas para las consultas 2 y 3
-- el DELETE es para poder correr el archivo más de una vez
DELETE FROM clientes WHERE id_cliente IN (6, 7);
DELETE FROM productos WHERE id_producto = 7;

INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
(6, 'Julián Ortiz', 'julian@mail.com', 'Salta', '2024-03-20'),
(7, 'Sofía Paz', 'sofia@mail.com', 'Neuquén', '2024-03-22');

INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
(7, 'Webcam HD', 2, 65.00, 25, 1);

-- Consulta 1: vista base (INNER JOIN)
-- Propósito: tener cada venta con los datos del cliente y del producto en una sola fila
SELECT
    v.fecha_venta,
    c.nombre AS cliente,
    c.ciudad,
    p.nombre_producto AS producto,
    cat.nombre_categoria AS categoria,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario AS total_venta
FROM ventas v
INNER JOIN clientes c ON v.id_cliente = c.id_cliente
INNER JOIN productos p ON v.id_producto = p.id_producto
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;

-- Hallazgo: de los 6444 facturados, 4950 son de Computación (77%). Las otras tres categorías suman poco.

-- Consulta 2: clientes sin ventas (LEFT JOIN)
-- Propósito: ver qué clientes nunca compraron para que CRM los contacte
SELECT c.nombre, c.email, c.fecha_registro
FROM clientes c
LEFT JOIN ventas v ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;

-- Hallazgo: 2 de los 7 clientes nunca compraron. Se registraron después de la última venta cargada,
-- así que CRM les puede mandar una oferta de primera compra.

-- Consulta 3: productos sin ventas (LEFT JOIN)
-- Propósito: ver qué productos del catálogo no se vendieron
SELECT p.nombre_producto, cat.nombre_categoria AS categoria, p.precio
FROM productos p
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas v ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;

-- Hallazgo: 1 de los 7 productos no tiene ventas, la Webcam HD, y hay 25 en stock.
-- El área de producto podría promocionarla o venderla junto con una laptop.

-- Consulta 4: consolidado (UNION ALL)
-- Propósito: comparar lo facturado en cada semana
-- no tengo el dato de online o presencial, así que en canal pongo la semana
SELECT canal, SUM(total) AS total_canal
FROM (
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Semana 1' AS canal
    FROM ventas
    WHERE fecha_venta <= '2024-03-10'
    UNION ALL
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Semana 2' AS canal
    FROM ventas
    WHERE fecha_venta > '2024-03-10'
) AS consolidado
GROUP BY canal;

-- Hallazgo: la semana 1 facturó 3620 y la semana 2 facturó 2824, con 5 ventas cada una.
-- La diferencia viene de la primera venta, que fue de 2 laptops.
