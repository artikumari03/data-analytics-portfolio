-- CDACL-006 Market Analysis | Question 12: What are the most reordered products in each department?
-- MySQL 5.7 has no window functions, so the top product per department is
-- found by joining each product's reorder count to its department maximum.
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
USE project_orders;

SELECT d.department, p.product_name, pr.total_reorders
FROM (
    SELECT product_id, SUM(reordered) AS total_reorders
    FROM order_products_train
    GROUP BY product_id
) pr
JOIN products p ON p.product_id = pr.product_id
JOIN departments d ON d.department_id = p.department_id
JOIN (
    SELECT p2.department_id, MAX(pr2.total_reorders) AS max_reorders
    FROM (
        SELECT product_id, SUM(reordered) AS total_reorders
        FROM order_products_train
        GROUP BY product_id
    ) pr2
    JOIN products p2 ON p2.product_id = pr2.product_id
    GROUP BY p2.department_id
) m ON m.department_id = p.department_id
   AND m.max_reorders = pr.total_reorders
ORDER BY pr.total_reorders DESC;
