-- CDACL-006 Market Analysis | Question 19: What are the top 10 users with the highest number of orders?
-- Ties on order count are broken by user_id
USE project_orders;

SELECT user_id, COUNT(*) AS total_orders
FROM orders
GROUP BY user_id
ORDER BY total_orders DESC, user_id ASC
LIMIT 10;
