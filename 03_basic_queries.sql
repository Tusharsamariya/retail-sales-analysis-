-- ============================================================
--  RETAIL SALES ANALYSIS
--  File       : 03_basic_queries.sql
--  Description: 10 tasks covering basic SELECT, WHERE, LIKE,
--               ORDER BY, LIMIT, and DISTINCT operations.
--  Dialect    : MySQL 8.0+
--  Author     : Tushar
--  Date       : Jun 2026
-- ============================================================

USE retail_sales;

-- ============================================================
-- Task 1: List all customers with their full name and email,
--         ordered alphabetically by last name.
-- ============================================================
SELECT
    customer_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    email,
    city,
    state
FROM customers
ORDER BY last_name ASC, first_name ASC;

-- ============================================================
-- Task 2: Find all products in the 'Electronics' category,
--         sorted by price descending.
-- ============================================================
SELECT
    product_id,
    product_name,
    price,
    stock_quantity,
    supplier
FROM products
WHERE category = 'Electronics'
ORDER BY price DESC;

-- ============================================================
-- Task 3: Show all orders placed on or after January 1, 2025,
--         along with their payment method and status.
-- ============================================================
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    payment_method
FROM orders
WHERE order_date >= '2025-01-01'
ORDER BY order_date ASC;

-- ============================================================
-- Task 4: Find all customers from Maharashtra state.
-- ============================================================
SELECT
    customer_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    city,
    email
FROM customers
WHERE state = 'Maharashtra'
ORDER BY city, last_name;

-- ============================================================
-- Task 5: List the top 10 most expensive products across
--         all categories.
-- ============================================================
SELECT
    product_id,
    product_name,
    category,
    price,
    supplier
FROM products
ORDER BY price DESC
LIMIT 10;

-- ============================================================
-- Task 6: Find all orders with status 'Cancelled'.
--         Show the order date and payment method as well.
-- ============================================================
SELECT
    order_id,
    customer_id,
    order_date,
    payment_method
FROM orders
WHERE status = 'Cancelled'
ORDER BY order_date DESC;

-- ============================================================
-- Task 7: Show all customers who joined in the year 2022.
-- ============================================================
SELECT
    customer_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    email,
    join_date,
    city
FROM customers
WHERE YEAR(join_date) = 2022
ORDER BY join_date ASC;

-- ============================================================
-- Task 8: Find all products with stock_quantity below 50
--         (low-stock alert).
-- ============================================================
SELECT
    product_id,
    product_name,
    category,
    price,
    stock_quantity,
    supplier
FROM products
WHERE stock_quantity < 50
ORDER BY stock_quantity ASC;

-- ============================================================
-- Task 9: List all unique cities from which customers have
--         registered, along with a count per city.
-- ============================================================
SELECT
    city,
    state,
    COUNT(*) AS customer_count
FROM customers
GROUP BY city, state
ORDER BY customer_count DESC;

-- ============================================================
-- Task 10: Show all orders paid via UPI, sorted by order_date
--          descending. Include only the last 20 orders.
-- ============================================================
SELECT
    order_id,
    customer_id,
    order_date,
    status
FROM orders
WHERE payment_method = 'UPI'
ORDER BY order_date DESC
LIMIT 20;
