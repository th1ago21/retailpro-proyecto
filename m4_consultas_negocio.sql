-- Thiago Mioni - Pre-entrega 4
-- SQL Server, usa la base creada en ventas_tech_db.sql

USE Ventas_Tech_DB;
GO

-- Consulta 1: resumen por mes
SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

-- Consulta 2: top 5 de productos por facturación
SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- Consulta 3: clientes con más de un pedido
SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;

-- Consulta 4: productos por encima o por debajo del promedio
-- primero saco el total de cada producto y después lo comparo con el promedio de esos totales
WITH totales AS (
    SELECT id_producto, SUM(cantidad * precio_unitario) AS total
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total,
    CASE
        WHEN total > (SELECT AVG(total) FROM totales) THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion
FROM totales;

-- Hallazgos
-- 1. El producto 1 junta el 56% de la facturación (3600 de 6444) con solo 3 unidades. Hay que cuidar que no falte stock.
-- 2. El producto 2 es el más vendido (13 unidades) pero suma apenas 364. Se podría ofrecer junto con los productos 1 y 3.
-- 3. Todos los clientes compraron 2 veces, pero el 1 y el 5 suman el 74% del total. Conviene hacerles seguimiento.
