-- =====================================================================
-- Project Code : CDACL-006 (Client Project)
-- Project Title: Market Analysis (SQL)
-- Database     : project_orders
-- RDBMS / Tool : MySQL 5.7 / MySQL Workbench
-- Submitted By : Arti
-- =====================================================================

USE project_orders;

-- ---------------------------------------------------------------------
-- Question 1: What are the top 10 aisles with the highest number of products?
-- ---------------------------------------------------------------------
SELECT a.aisle_id, a.aisle, COUNT(p.product_id) AS total_products
FROM products p
JOIN aisles a ON p.aisle_id = a.aisle_id
GROUP BY a.aisle_id, a.aisle
ORDER BY total_products DESC
LIMIT 10;

-- ---------------------------------------------------------------------
-- Question 2: How many unique departments are there in the dataset?
-- ---------------------------------------------------------------------
SELECT COUNT(DISTINCT department_id) AS unique_departments
FROM departments;

-- ---------------------------------------------------------------------
-- Question 3: What is the distribution of products across departments?
-- ---------------------------------------------------------------------
SELECT d.department_id, d.department,
       COUNT(p.product_id) AS total_products,
       ROUND(100 * COUNT(p.product_id) / (SELECT COUNT(*) FROM products), 2) AS pct_of_products
FROM products p
JOIN departments d ON p.department_id = d.department_id
GROUP BY d.department_id, d.department
ORDER BY total_products DESC;

-- ---------------------------------------------------------------------
-- Question 4: What are the top 10 products with the highest reorder rates?
-- Reorder rate = share of a product's order lines that were reorders.
-- Only products ordered at least 100 times are ranked, so one-off items with
-- a 100% rate do not crowd out genuinely popular repeat purchases.
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
-- ---------------------------------------------------------------------
SELECT p.product_id, p.product_name, pr.times_ordered, pr.reorder_rate
FROM (
    SELECT product_id,
           COUNT(*) AS times_ordered,
           ROUND(AVG(reordered), 4) AS reorder_rate
    FROM order_products_train
    GROUP BY product_id
    HAVING COUNT(*) >= 100
) pr
JOIN products p ON p.product_id = pr.product_id
ORDER BY pr.reorder_rate DESC, pr.times_ordered DESC
LIMIT 10;

-- ---------------------------------------------------------------------
-- Question 5: How many unique users have placed orders in the dataset?
-- ---------------------------------------------------------------------
SELECT COUNT(DISTINCT user_id) AS unique_users
FROM orders;

-- ---------------------------------------------------------------------
-- Question 6: What is the average number of days between orders for each user?
-- In this table a user's first order (order_number = 1) has days_since_prior_order
-- stored as 0 instead of NULL, so first orders are excluded from the average.
-- ---------------------------------------------------------------------
SELECT user_id,
       COUNT(*) AS total_orders,
       ROUND(AVG(CASE WHEN order_number > 1 THEN days_since_prior_order END), 2) AS avg_days_between_orders
FROM orders
GROUP BY user_id
ORDER BY user_id;

-- ---------------------------------------------------------------------
-- Question 7: What are the peak hours of order placement during the day?
-- Hours ranked from busiest to quietest
-- ---------------------------------------------------------------------
SELECT order_hour_of_day,
       COUNT(*) AS total_orders,
       ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM orders), 2) AS pct_of_orders
FROM orders
GROUP BY order_hour_of_day
ORDER BY total_orders DESC;

-- ---------------------------------------------------------------------
-- Question 8: How does order volume vary by day of the week?
-- order_dow is stored as 0-6 (in the Instacart source data 0 = Sunday)
-- ---------------------------------------------------------------------
SELECT order_dow,
       COUNT(*) AS total_orders,
       ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM orders), 2) AS pct_of_orders
FROM orders
GROUP BY order_dow
ORDER BY order_dow;

-- ---------------------------------------------------------------------
-- Question 9: What are the top 10 most ordered products?
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
-- ---------------------------------------------------------------------
SELECT p.product_id, p.product_name, pc.times_ordered
FROM (
    SELECT product_id, COUNT(*) AS times_ordered
    FROM order_products_train
    GROUP BY product_id
) pc
JOIN products p ON p.product_id = pc.product_id
ORDER BY pc.times_ordered DESC
LIMIT 10;

-- ---------------------------------------------------------------------
-- Question 10: How many users have placed orders in each department?
-- Joins order items -> products (department) -> orders (user)
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
-- ---------------------------------------------------------------------
SELECT d.department, COUNT(DISTINCT o.user_id) AS unique_users
FROM (
    SELECT DISTINCT t.order_id, p.department_id
    FROM order_products_train t
    JOIN products p ON p.product_id = t.product_id
) od
JOIN orders o ON o.order_id = od.order_id
JOIN departments d ON d.department_id = od.department_id
GROUP BY d.department
ORDER BY unique_users DESC;

-- ---------------------------------------------------------------------
-- Question 11: What is the average number of products per order?
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS total_order_lines,
       COUNT(DISTINCT order_id) AS total_orders,
       ROUND(COUNT(*) / COUNT(DISTINCT order_id), 2) AS avg_products_per_order
FROM order_products_train;

-- ---------------------------------------------------------------------
-- Question 12: What are the most reordered products in each department?
-- MySQL 5.7 has no window functions, so the top product per department is
-- found by joining each product's reorder count to its department maximum.
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
-- ---------------------------------------------------------------------
SELECT d.department, p.product_name, pr.total_reorders
FROM (
    SELECT product_id, SUM(reordered) AS total_reorders
    FROM order_products_train
    GROUP BY product_id
) pr
JOIN products p ON p.product_id = pr.product_id
JOIN departments d ON d.department_id = p.department_id
JOIN (
    SELECT p2.department_id, MAX(pr2.total_reorders) AS max_reorders
    FROM (
        SELECT product_id, SUM(reordered) AS total_reorders
        FROM order_products_train
        GROUP BY product_id
    ) pr2
    JOIN products p2 ON p2.product_id = pr2.product_id
    GROUP BY p2.department_id
) m ON m.department_id = p.department_id
   AND m.max_reorders = pr.total_reorders
ORDER BY pr.total_reorders DESC;

-- ---------------------------------------------------------------------
-- Question 13: How many products have been reordered more than once?
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS products_reordered_more_than_once
FROM (
    SELECT product_id
    FROM order_products_train
    WHERE reordered = 1
    GROUP BY product_id
    HAVING COUNT(*) > 1
) x;

-- ---------------------------------------------------------------------
-- Question 14: What is the average number of products added to the cart per order?
-- Uses add_to_cart_order: the highest cart position in an order equals the
-- number of products added to that cart.
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
-- ---------------------------------------------------------------------
SELECT ROUND(AVG(items_in_cart), 2) AS avg_products_added_to_cart,
       MIN(items_in_cart) AS min_cart,
       MAX(items_in_cart) AS max_cart
FROM (
    SELECT order_id, MAX(add_to_cart_order) AS items_in_cart
    FROM order_products_train
    GROUP BY order_id
) c;

-- ---------------------------------------------------------------------
-- Question 15: How does the number of orders vary by hour of the day?
-- Full 24-hour profile in clock order (Q07 ranks the same hours by volume)
-- ---------------------------------------------------------------------
SELECT order_hour_of_day, COUNT(*) AS total_orders
FROM orders
GROUP BY order_hour_of_day
ORDER BY order_hour_of_day;

-- ---------------------------------------------------------------------
-- Question 16: What is the distribution of order sizes (number of products per order)?
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
-- ---------------------------------------------------------------------
SELECT order_size, COUNT(*) AS num_orders
FROM (
    SELECT order_id, COUNT(*) AS order_size
    FROM order_products_train
    GROUP BY order_id
) s
GROUP BY order_size
ORDER BY order_size;

-- ---------------------------------------------------------------------
-- Question 17: What is the average reorder rate for products in each aisle?
-- Reorder rate per aisle = reordered lines / all lines for the aisle's products
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
-- ---------------------------------------------------------------------
SELECT a.aisle,
       SUM(pr.n_lines) AS order_lines,
       ROUND(SUM(pr.reorders) / SUM(pr.n_lines), 4) AS avg_reorder_rate
FROM (
    SELECT product_id, SUM(reordered) AS reorders, COUNT(*) AS n_lines
    FROM order_products_train
    GROUP BY product_id
) pr
JOIN products p ON p.product_id = pr.product_id
JOIN aisles a ON a.aisle_id = p.aisle_id
GROUP BY a.aisle
ORDER BY avg_reorder_rate DESC;

-- ---------------------------------------------------------------------
-- Question 18: How does the average order size vary by day of the week?
-- order_products_train is the order-items table available in project_orders
-- (the brief calls it 'Order Products Prior'; columns are identical).
-- ---------------------------------------------------------------------
SELECT o.order_dow,
       COUNT(*) AS orders,
       ROUND(AVG(s.order_size), 2) AS avg_order_size
FROM (
    SELECT order_id, COUNT(*) AS order_size
    FROM order_products_train
    GROUP BY order_id
) s
JOIN orders o ON o.order_id = s.order_id
GROUP BY o.order_dow
ORDER BY o.order_dow;

-- ---------------------------------------------------------------------
-- Question 19: What are the top 10 users with the highest number of orders?
-- Ties on order count are broken by user_id
-- ---------------------------------------------------------------------
SELECT user_id, COUNT(*) AS total_orders
FROM orders
GROUP BY user_id
ORDER BY total_orders DESC, user_id ASC
LIMIT 10;

-- ---------------------------------------------------------------------
-- Question 20: How many products belong to each aisle and department?
-- ---------------------------------------------------------------------
SELECT d.department, a.aisle, COUNT(p.product_id) AS total_products
FROM products p
JOIN aisles a ON p.aisle_id = a.aisle_id
JOIN departments d ON p.department_id = d.department_id
GROUP BY d.department, a.aisle
ORDER BY d.department, total_products DESC;
