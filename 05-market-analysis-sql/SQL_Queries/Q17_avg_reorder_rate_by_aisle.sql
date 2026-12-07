-- CDACL-006 Market Analysis | Question 17: What is the average reorder rate for products in each aisle?
-- Reorder rate per aisle = reordered lines / all lines for the aisle's products
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
USE project_orders;

SELECT a.aisle,
       SUM(pr.n_lines) AS order_lines,
       ROUND(SUM(pr.reorders) / SUM(pr.n_lines), 4) AS avg_reorder_rate
FROM (
    SELECT product_id, SUM(reordered) AS reorders, COUNT(*) AS n_lines
    FROM order_products_train
    GROUP BY product_id
) pr
JOIN products p ON p.product_id = pr.product_id
JOIN aisles a ON a.aisle_id = p.aisle_id
GROUP BY a.aisle
ORDER BY avg_reorder_rate DESC;
