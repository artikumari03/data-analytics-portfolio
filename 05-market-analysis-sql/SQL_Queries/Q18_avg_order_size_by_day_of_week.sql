-- CDACL-006 Market Analysis | Question 18: How does the average order size vary by day of the week?
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
USE project_orders;

SELECT o.order_dow,
       COUNT(*) AS orders,
       ROUND(AVG(s.order_size), 2) AS avg_order_size
FROM (
    SELECT order_id, COUNT(*) AS order_size
    FROM order_products_train
    GROUP BY order_id
) s
JOIN orders o ON o.order_id = s.order_id
GROUP BY o.order_dow
ORDER BY o.order_dow;
