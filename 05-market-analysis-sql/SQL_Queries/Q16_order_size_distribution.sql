-- CDACL-006 Market Analysis | Question 16: What is the distribution of order sizes (number of products per order)?
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
USE project_orders;

SELECT order_size, COUNT(*) AS num_orders
FROM (
    SELECT order_id, COUNT(*) AS order_size
    FROM order_products_train
    GROUP BY order_id
) s
GROUP BY order_size
ORDER BY order_size;
