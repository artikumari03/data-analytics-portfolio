-- CDACL-006 Market Analysis | Question 14: What is the average number of products added to the cart per order?
-- Uses add_to_cart_order: the highest cart position in an order equals the
-- number of products added to that cart.
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
USE project_orders;

SELECT ROUND(AVG(items_in_cart), 2) AS avg_products_added_to_cart,
       MIN(items_in_cart) AS min_cart,
       MAX(items_in_cart) AS max_cart
FROM (
    SELECT order_id, MAX(add_to_cart_order) AS items_in_cart
    FROM order_products_train
    GROUP BY order_id
) c;
