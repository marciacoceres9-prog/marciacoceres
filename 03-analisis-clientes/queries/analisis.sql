-- =====================================================
-- ANÁLISIS DE COMPORTAMIENTO DE CLIENTES
-- Sueñitos Mueblería Infantil · 2012-2016
-- Marcia Coceres · Data Analyst Jr
-- =====================================================

-- 1. RESUMEN GENERAL DE CLIENTES
SELECT 
    COUNT(DISTINCT cliente_id) AS total_clientes,
    COUNT(pedido_id) AS total_pedidos,
    SUM(monto) AS facturacion_total,
    AVG(monto) AS ticket_promedio_global
FROM pedidos;

-- =====================================================

-- 2. RANKING DE CLIENTES POR VALOR TOTAL
SELECT 
    c.cliente_id,
    c.nombre,
    c.ciudad,
    COUNT(p.pedido_id) AS total_pedidos,
    SUM(p.monto) AS total_gastado,
    AVG(p.monto) AS ticket_promedio,
    MAX(p.fecha_pedido) AS ultima_compra
FROM clientes c
JOIN pedidos p ON c.cliente_id = p.cliente_id
GROUP BY c.cliente_id, c.nombre, c.ciudad
ORDER BY total_gastado DESC
LIMIT 10;

-- =====================================================

-- 3. SEGMENTACIÓN POR FRECUENCIA DE COMPRA
SELECT 
    segmento,
    COUNT(*) AS cantidad_clientes,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS porcentaje
FROM (
    SELECT 
        cliente_id,
        CASE 
            WHEN COUNT(pedido_id) >= 5 THEN 'Frecuente'
            WHEN COUNT(pedido_id) >= 2 THEN 'Ocasional'
            ELSE 'Único'
        END AS segmento
    FROM pedidos
    GROUP BY cliente_id
) seg
GROUP BY segmento
ORDER BY cantidad_clientes DESC;

-- =====================================================

-- 4. CLIENTES INACTIVOS (más de 90 días sin comprar)
SELECT 
    c.cliente_id,
    c.nombre,
    c.telefono,
    MAX(p.fecha_pedido) AS ultima_compra,
    DATEDIFF(CURDATE(), MAX(p.fecha_pedido)) AS dias_inactivo,
    SUM(p.monto) AS valor_historico
FROM clientes c
JOIN pedidos p ON c.cliente_id = p.cliente_id
GROUP BY c.cliente_id, c.nombre, c.telefono
HAVING dias_inactivo > 90
ORDER BY valor_historico DESC;

-- =====================================================

-- 5. ANÁLISIS DE CATEGORÍAS MÁS COMPRADAS
SELECT 
    categoria_producto,
    COUNT(pedido_id) AS cantidad_pedidos,
    SUM(monto) AS facturacion,
    AVG(monto) AS ticket_promedio,
    COUNT(DISTINCT cliente_id) AS clientes_unicos
FROM pedidos
GROUP BY categoria_producto
ORDER BY facturacion DESC;

-- =====================================================

-- 6. ESTACIONALIDAD - VENTAS POR MES
SELECT 
    YEAR(fecha_pedido) AS año,
    MONTH(fecha_pedido) AS mes,
    MONTHNAME(fecha_pedido) AS nombre_mes,
    COUNT(pedido_id) AS pedidos,
    SUM(monto) AS facturacion
FROM pedidos
GROUP BY YEAR(fecha_pedido), MONTH(fecha_pedido), MONTHNAME(fecha_pedido)
ORDER BY año, mes;

-- =====================================================

-- 7. CLIENTES NUEVOS VS RECURRENTES POR TRIMESTRE
SELECT 
    CONCAT(YEAR(primera_compra), ' Q', QUARTER(primera_compra)) AS trimestre,
    COUNT(*) AS clientes_nuevos
FROM (
    SELECT cliente_id, MIN(fecha_pedido) AS primera_compra
    FROM pedidos
    GROUP BY cliente_id
) primeras
GROUP BY trimestre
ORDER BY trimestre;
