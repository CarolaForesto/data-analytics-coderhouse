USE Ventas_Tech_DB;

-- =====================================
-- CONSULTA 1: Vista base del proyecto (INNER JOIN)
-- Propósito: integrar la información de ventas, clientes, productos y categorías para el análisis.

SELECT
    v.fecha_venta,
    c.nombre AS nombre_cliente,
    c.ciudad,
    p.nombre_producto,
    cat.nombre_categoria,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario AS total_venta
FROM ventas AS v
INNER JOIN clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN categorias AS cat
    ON p.id_categoria = cat.id_categoria;

-- Hallazgo: Computación es la categoría con mayor facturación, concentrando el 76,82% del total de las ventas.
-- =====================================

-- =====================================
-- Carga de registros adicionales sin ventas
-- =====================================

-- Ejecutar este bloque una sola vez para cargar los registros adicionales de la preentrega 5.

/*
INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro)
VALUES
    (6, 'Julián Ortiz', 'julian@mail.com', 'Salta', '2024-03-20'),
    (7, 'Sofía Paz', 'sofia@mail.com', 'Neuquén', '2024-03-22');

INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo)
VALUES
    (7, 'Webcam HD', 2, 65.00, 25, 1);
    */

-- =====================================
-- CONSULTA 2: Clientes sin ventas (LEFT JOIN)
-- Propósito: identificar clientes que nunca compraron para que el equipo de CRM pueda contactarlos.

SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;

-- Hallazgo: 2 de los 7 clientes registrados aún no realizaron ninguna compra. El equipo de CRM puede contactarlos para incentivar su primera compra.
-- =====================================

-- =====================================
-- CONSULTA 3: Productos sin ventas (LEFT JOIN)
-- Propósito: identificar productos sin movimiento para que el área de producto pueda analizarlos.

SELECT
    p.nombre_producto,
    cat.nombre_categoria,
    p.precio
FROM productos AS p
LEFT JOIN ventas AS v
    ON p.id_producto = v.id_producto
INNER JOIN categorias AS cat
    ON p.id_categoria = cat.id_categoria
WHERE v.id_venta IS NULL;

-- Hallazgo: 1 de los 7 productos del catálogo no registra ventas. El área de producto puede revisar la estrategia comercial de Webcam HD para incentivar su venta.
-- =====================================

-- =====================================
-- CONSULTA 4: Consolidado por canal (UNION ALL)
-- Propósito: comparar la facturación de dos períodos de marzo de 2024.

SELECT
    canal,
    SUM(total) AS total_canal
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Del 1 al 10 de marzo' AS canal
    FROM ventas
    WHERE fecha_venta BETWEEN '2024-03-01' AND '2024-03-10'

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Del 11 al 31 de marzo' AS canal
    FROM ventas
    WHERE fecha_venta BETWEEN '2024-03-11' AND '2024-03-31'
) AS consolidado
GROUP BY canal;

-- Hallazgo: el período del 1 al 10 de marzo concentra el 56,18% de la facturación total del mes, superando al período del 11 al 31 de marzo.
-- =====================================