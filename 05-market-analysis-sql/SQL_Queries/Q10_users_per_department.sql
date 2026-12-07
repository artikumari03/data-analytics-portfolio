-- CDACL-006 Market Analysis | Question 10: How many users have placed orders in each department?
-- Joins order items -> products (department) -> orders (user)
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
USE project_orders;

SELECT d.department, COUNT(DISTINCT o.user_id) AS unique_users
FROM (
    SELECT DISTINCT t.order_id, p.department_id
    FROM order_products_train t
    JOIN products p ON p.product_id = t.product_id
) od
JOIN orders o ON o.order_id = od.order_id
JOIN departments d ON d.department_id = od.department_id
GROUP BY d.department
ORDER BY unique_users DESC;
