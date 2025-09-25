USE w3schools;

-- 1. 
SELECT COUNT(DISTINCT c.customer_id) AS clientes_con_envios
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Shipped';

-- 2. 
SELECT c.customer_name, o.order_id, o.order_date, e.first_name, e.last_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN employees e ON o.employee_id = e.employee_id;

-- 3. 
SELECT c.customer_name, COUNT(o.order_id) AS total
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 3;

-- 4. 
SELECT c.customer_name, COUNT(o.order_id) AS total
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;


USE appledb;

SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM ventas;

-- 1. 
SELECT nombre FROM clientes
WHERE cliente_id IN (
    SELECT DISTINCT cliente_id
    FROM ventas
);

-- 2. 
SELECT c.nombre, p.nombre_producto, sub.total_cantidad
FROM (
    SELECT cliente_id, producto_id, SUM(cantidad) AS total_cantidad
    FROM ventas
    WHERE fecha_venta BETWEEN "2024-09-01" AND "2024-09-30"
    GROUP BY cliente_id, producto_id
) sub
JOIN clientes c ON sub.cliente_id = c.cliente_id
JOIN productos p ON sub.producto_id = p.producto_id;

-- 3. 
SELECT nombre FROM clientes
WHERE cliente_id IN (
    SELECT DISTINCT v.cliente_id
    FROM ventas v
    JOIN productos p ON v.producto_id = p.producto_id
    WHERE p.categoria = "Electrónica"
);


-- 4. 
SELECT v.venta_id, v.cliente_id, v.producto_id, v.cantidad, v.fecha_venta
FROM ventas v
JOIN clientes c ON v.cliente_id = c.cliente_id;

-- 5. 
SELECT v.venta_id, c.nombre AS cliente, p.nombre_producto, v.cantidad, v.fecha_venta
FROM ventas v
JOIN clientes c ON v.cliente_id = c.cliente_id
JOIN productos p ON v.producto_id = p.producto_id;

-- 6. 
SELECT v.venta_id,
       (SELECT nombre FROM clientes c WHERE c.cliente_id = v.cliente_id) AS cliente,
       v.producto_id, v.cantidad, v.fecha_venta
FROM ventas v;

-- 7. 
SELECT AVG(precio) AS precio_promedio_vendidos
FROM productos
WHERE producto_id IN (
    SELECT DISTINCT producto_id
    FROM ventas
);



