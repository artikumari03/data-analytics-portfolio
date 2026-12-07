-- CDACL-006 Market Analysis | Question 15: How does the number of orders vary by hour of the day?
-- Full 24-hour profile in clock order (Q07 ranks the same hours by volume)
USE project_orders;

SELECT order_hour_of_day, COUNT(*) AS total_orders
FROM orders
GROUP BY order_hour_of_day
ORDER BY order_hour_of_day;
