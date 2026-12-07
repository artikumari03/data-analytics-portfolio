-- CDACL-006 Market Analysis | Question 20: How many products belong to each aisle and department?
USE project_orders;

SELECT d.department, a.aisle, COUNT(p.product_id) AS total_products
FROM products p
JOIN aisles a ON p.aisle_id = a.aisle_id
JOIN departments d ON p.department_id = d.department_id
GROUP BY d.department, a.aisle
ORDER BY d.department, total_products DESC;
