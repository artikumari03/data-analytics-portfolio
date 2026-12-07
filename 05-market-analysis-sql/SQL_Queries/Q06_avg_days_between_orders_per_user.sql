-- CDACL-006 Market Analysis | Question 6: What is the average number of days between orders for each user?
-- In this table a user's first order (order_number = 1) has days_since_prior_order
-- stored as 0 instead of NULL, so first orders are excluded from the average.
USE project_orders;

SELECT user_id,
       COUNT(*) AS total_orders,
       ROUND(AVG(CASE WHEN order_number > 1 THEN days_since_prior_order END), 2) AS avg_days_between_orders
FROM orders
GROUP BY user_id
ORDER BY user_id;
