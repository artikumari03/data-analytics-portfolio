-- CDACL-006 Market Analysis | Question 8: How does order volume vary by day of the week?
-- order_dow is stored as 0-6 (in the Instacart source data 0 = Sunday)
USE project_orders;

SELECT order_dow,
       COUNT(*) AS total_orders,
       ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM orders), 2) AS pct_of_orders
FROM orders
GROUP BY order_dow
ORDER BY order_dow;
