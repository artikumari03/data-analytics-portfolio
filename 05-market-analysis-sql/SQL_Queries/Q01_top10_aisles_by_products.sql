-- CDACL-006 Market Analysis | Question 1: What are the top 10 aisles with the highest number of products?
USE project_orders;

SELECT a.aisle_id, a.aisle, COUNT(p.product_id) AS total_products
FROM products p
JOIN aisles a ON p.aisle_id = a.aisle_id
GROUP BY a.aisle_id, a.aisle
ORDER BY total_products DESC
LIMIT 10;
