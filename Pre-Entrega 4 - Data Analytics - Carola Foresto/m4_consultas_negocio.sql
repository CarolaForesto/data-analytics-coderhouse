USE Ventas_Tech_DB;

-- =====================================
-- CONSULTA 1: Resumen ejecutivo mensual
-- =====================================

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

-- =====================================
-- CONSULTA 2: Ranking de productos
-- =====================================

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- =====================================
-- CONSULTA 3: Clientes recurrentes
-- =====================================

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;

-- =====================================
-- CONSULTA 4: Productos por encima/debajo del promedio
-- =====================================

WITH facturacion_productos AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (
            SELECT AVG(total_facturado)
            FROM facturacion_productos
        ) THEN 'Por encima'
        ELSE 'Por debajo'
    END AS clasificacion
FROM facturacion_productos;

-- =====================================
-- HALLAZGOS DE NEGOCIO
-- =====================================

-- 1. En marzo de 2024 se registraron 10 pedidos, con una facturación total de 6444,00 y un ticket promedio de 644,40.

-- 2. El producto 1 lidera la facturación con un total de 3600,00, concentrando el 55,87% de la facturación total del mes.

-- 3. Los cinco clientes son recurrentes y realizaron dos pedidos cada uno. El cliente 1 registra el mayor gasto, con un total de 2640,00.
