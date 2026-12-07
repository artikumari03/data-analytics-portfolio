-- CDACL-006 Market Analysis | Question 4: What are the top 10 products with the highest reorder rates?
-- Reorder rate = share of a product's order lines that were reorders.
-- Only products ordered at least 100 times are ranked, so one-off items with
-- a 100% rate do not crowd out genuinely popular repeat purchases.
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
USE project_orders;

SELECT p.product_id, p.product_name, pr.times_ordered, pr.reorder_rate
FROM (
    SELECT product_id,
           COUNT(*) AS times_ordered,
           ROUND(AVG(reordered), 4) AS reorder_rate
    FROM order_products_train
    GROUP BY product_id
    HAVING COUNT(*) >= 100
) pr
JOIN products p ON p.product_id = pr.product_id
ORDER BY pr.reorder_rate DESC, pr.times_ordered DESC
LIMIT 10;
