-- CDACL-006 Market Analysis | Question 11: What is the average number of products per order?
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
USE project_orders;

SELECT COUNT(*) AS total_order_lines,
       COUNT(DISTINCT order_id) AS total_orders,
       ROUND(COUNT(*) / COUNT(DISTINCT order_id), 2) AS avg_products_per_order
FROM order_products_train;
