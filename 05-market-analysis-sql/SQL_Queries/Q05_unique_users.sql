-- CDACL-006 Market Analysis | Question 5: How many unique users have placed orders in the dataset?
USE project_orders;

SELECT COUNT(DISTINCT user_id) AS unique_users
FROM orders;
