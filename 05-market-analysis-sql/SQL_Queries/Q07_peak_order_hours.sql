-- CDACL-006 Market Analysis | Question 7: What are the peak hours of order placement during the day?
-- Hours ranked from busiest to quietest
USE project_orders;

SELECT order_hour_of_day,
       COUNT(*) AS total_orders,
       ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM orders), 2) AS pct_of_orders
FROM orders
GROUP BY order_hour_of_day
ORDER BY total_orders DESC;
