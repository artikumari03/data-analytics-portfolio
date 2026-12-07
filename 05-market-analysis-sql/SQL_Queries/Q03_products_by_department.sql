-- CDACL-006 Market Analysis | Question 3: What is the distribution of products across departments?
USE project_orders;

SELECT d.department_id, d.department,
       COUNT(p.product_id) AS total_products,
       ROUND(100 * COUNT(p.product_id) / (SELECT COUNT(*) FROM products), 2) AS pct_of_products
FROM products p
JOIN departments d ON p.department_id = d.department_id
GROUP BY d.department_id, d.department
ORDER BY total_products DESC;
