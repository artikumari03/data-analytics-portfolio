-- CDACL-006 Market Analysis | Supporting script: data quality checks
-- Profiles the tables before analysis (row counts, key matches, gaps).
USE project_orders;

SELECT 'orders: total rows' AS check_name, COUNT(*) AS value FROM orders
UNION ALL SELECT CONCAT('orders: eval_set = ', eval_set), COUNT(*) FROM orders GROUP BY eval_set
UNION ALL SELECT 'orders: first orders (days_since_prior_order IS NULL)', SUM(days_since_prior_order IS NULL) FROM orders
UNION ALL SELECT 'order_products_train: total rows', COUNT(*) FROM order_products_train
UNION ALL SELECT 'order_products_train: distinct orders', COUNT(DISTINCT order_id) FROM order_products_train
UNION ALL SELECT 'order_products_train: orders found in orders table', COUNT(*) FROM (SELECT DISTINCT order_id FROM order_products_train) t JOIN orders o ON o.order_id = t.order_id
UNION ALL SELECT 'order_products_train: distinct products', COUNT(DISTINCT product_id) FROM order_products_train
UNION ALL SELECT 'order_products_train: overall reorder rate (x10000)', ROUND(10000 * AVG(reordered)) FROM order_products_train
UNION ALL SELECT 'products: total', COUNT(*) FROM products
UNION ALL SELECT 'products: in aisle "missing"', COUNT(*) FROM products p JOIN aisles a ON a.aisle_id = p.aisle_id WHERE a.aisle = 'missing'
UNION ALL SELECT 'products: never ordered in order_products_train', COUNT(*) FROM products p LEFT JOIN (SELECT DISTINCT product_id FROM order_products_train) t ON t.product_id = p.product_id WHERE t.product_id IS NULL;
