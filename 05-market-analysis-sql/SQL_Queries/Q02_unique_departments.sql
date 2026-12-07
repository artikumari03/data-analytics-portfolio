-- CDACL-006 Market Analysis | Question 2: How many unique departments are there in the dataset?
USE project_orders;

SELECT COUNT(DISTINCT department_id) AS unique_departments
FROM departments;
