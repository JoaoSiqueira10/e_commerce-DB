-- queries.sql
-- Q1
SELECT a.username, COUNT(o.order_id) AS total_orders
FROM accounts a
LEFT JOIN orders o ON a.account_id = o.account_id
GROUP BY a.username
ORDER BY total_orders DESC;

-- Q2
SELECT p.party_id, p.name, s.seller_code, sup.supplier_code
FROM party p
JOIN sellers s ON p.party_id = s.party_id
JOIN suppliers sup ON p.party_id = sup.party_id;

-- Q3
SELECT pr.product_id, pr.name AS product_name,
       ps.supplier_id, pa.name AS supplier_name,
       i.warehouse, i.quantity
FROM products pr
LEFT JOIN product_suppliers ps ON pr.product_id = ps.product_id
LEFT JOIN suppliers sup ON ps.supplier_id = sup.supplier_id
LEFT JOIN party pa ON sup.party_id = pa.party_id
LEFT JOIN inventory i ON pr.product_id = i.product_id
ORDER BY pr.name, pa.name;

-- Q4
SELECT pa.name AS supplier_name, pr.name AS product_name
FROM product_suppliers ps
JOIN suppliers s ON ps.supplier_id = s.supplier_id
JOIN party pa ON s.party_id = pa.party_id
JOIN products pr ON ps.product_id = pr.product_id
ORDER BY pa.name, pr.name;

-- Q5
SELECT o.order_id, a.username,
       SUM(oi.quantity * oi.unit_price) AS total_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN accounts a ON o.account_id = a.account_id
GROUP BY o.order_id, a.username
ORDER BY total_order_value DESC;

-- Q6
SELECT a.username, COUNT(o.order_id) AS num_orders
FROM accounts a
JOIN orders o ON a.account_id = o.account_id
GROUP BY a.username
HAVING COUNT(o.order_id) > 1
ORDER BY num_orders DESC;

-- Q7
SELECT product_id, sku, name, price
FROM products
WHERE price > 100
ORDER BY price DESC;

-- Q8
SELECT o.order_id,
       a.username,
       SUM(oi.quantity * oi.unit_price) AS order_total,
       COALESCE(SUM(p.paid_amount),0) AS paid_total,
       sh.status AS shipment_status,
       sh.tracking_code
FROM orders o
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN payments p ON o.order_id = p.order_id
LEFT JOIN shipments sh ON o.order_id = sh.order_id
JOIN accounts a ON o.account_id = a.account_id
GROUP BY o.order_id, a.username, sh.status, sh.tracking_code
ORDER BY o.order_date DESC;

-- Q9
SELECT pr.product_id, pr.name, i.warehouse, i.quantity
FROM inventory i
JOIN products pr ON i.product_id = pr.product_id
WHERE i.quantity < 10
ORDER BY i.quantity ASC;
