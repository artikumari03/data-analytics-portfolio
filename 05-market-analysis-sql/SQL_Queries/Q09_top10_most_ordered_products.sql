-- CDACL-006 Market Analysis | Question 9: What are the top 10 most ordered products?
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
USE project_orders;

SELECT p.product_id, p.product_name, pc.times_ordered
FROM (
    SELECT product_id, COUNT(*) AS times_ordered
    FROM order_products_train
    GROUP BY product_id
) pc
JOIN products p ON p.product_id = pc.product_id
ORDER BY pc.times_ordered DESC
LIMIT 10;
