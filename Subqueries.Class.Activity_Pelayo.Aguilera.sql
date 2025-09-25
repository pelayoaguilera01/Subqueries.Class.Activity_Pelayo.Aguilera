use w3schools;
-- Contar el número de clientes que tienen pedidos en estado 'Shipped'
SELECT COUNT(DISTINCT customer_id) AS num_clientes_con_pedidos_shipped
FROM orders
WHERE status = 'Shipped';

-- Mostrar los clientes, sus pedidos y el empleado que gestionó el pedido
SELECT 
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status,
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS empleado
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN employees e ON o.employee_id = e.employee_id
ORDER BY c.customer_id, o.order_date;

-- Obtener los clientes que han realizado más de 3 pedidos
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

-- Obtener el número total de pedidos por cliente
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_pedidos
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_pedidos DESC;

use appledb;
-- Subquery: Obtener los nombres de los clientes que han realizado al menos una venta
SELECT nombre
FROM clientes
WHERE cliente_id IN (
    SELECT DISTINCT cliente_id
    FROM ventas
);

-- Subquery en la cláusula FROM: Obtener el total de compras por cliente y producto en el último mes
SELECT
    sub.cliente_id,
    sub.producto_id,
    sub.total_cantidad
FROM (
    SELECT
        cliente_id,
        producto_id,
        SUM(cantidad) AS total_cantidad
    FROM ventas
    WHERE fecha_venta >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
    GROUP BY cliente_id, producto_id
) AS sub;

-- Subquery en la cláusula WHERE: Obtener clientes que compraron productos de Electrónica (con 1 join y cliente_id)
SELECT DISTINCT c.cliente_id
FROM clientes c
JOIN ventas v ON c.cliente_id = v.cliente_id
WHERE v.producto_id IN (
    SELECT producto_id
    FROM productos
    WHERE categoria = 'Electrónica'
);

-- Con 2 joins mostrando el nombre del cliente: clientes que compraron productos de Electrónica
SELECT DISTINCT c.cliente_id, c.nombre
FROM clientes c
JOIN ventas v ON c.cliente_id = v.cliente_id
JOIN productos p ON v.producto_id = p.producto_id
WHERE p.categoria = 'Electrónica';

-- Con subquery: clientes que compraron productos de Electrónica
SELECT nombre
FROM clientes
WHERE cliente_id IN (
    SELECT cliente_id
    FROM ventas
    WHERE producto_id IN (
        SELECT producto_id
        FROM productos
        WHERE categoria = 'Electrónica'
    )
);

-- Subquery para obtener el precio promedio de productos vendidos
SELECT AVG(precio) AS precio_promedio
FROM productos
WHERE producto_id IN (
    SELECT DISTINCT producto_id
    FROM ventas
);





