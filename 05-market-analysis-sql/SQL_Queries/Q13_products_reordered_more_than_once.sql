-- CDACL-006 Market Analysis | Question 13: How many products have been reordered more than once?
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
USE project_orders;

SELECT COUNT(*) AS products_reordered_more_than_once
FROM (
    SELECT product_id
    FROM order_products_train
    WHERE reordered = 1
    GROUP BY product_id
    HAVING COUNT(*) > 1
) x;
