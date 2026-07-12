-- ============================================================
--  RETAIL SALES ANALYSIS
--  File       : 04_joins_aggregations.sql
--  Description: 10 tasks covering INNER/LEFT/RIGHT JOINs,
--               GROUP BY, HAVING, and aggregate functions.
--  Dialect    : MySQL 8.0+
--  Author     : Tushar
--  Date       : Jun 2026
-- ============================================================

USE retail_sales;

-- ============================================================
-- Task 11: Calculate total revenue per order (JOIN orders and
--          order_items). Show order_id, order_date, and total.
-- ============================================================
SELECT
    o.order_id,
    o.order_date,
    o.status,
    o.payment_method,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS order_total
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, o.status, o.payment_method
ORDER BY order_total DESC
LIMIT 20;

-- ============================================================
-- Task 12: For each customer, show their full name and the
--          total number of orders they have placed.
-- ============================================================
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.city,
    COUNT(o.order_id)                       AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
ORDER BY total_orders DESC;

-- ============================================================
-- Task 13: Find the average order value (revenue) grouped by
--          payment method.
-- ============================================================
SELECT
    o.payment_method,
    COUNT(DISTINCT o.order_id)                       AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)       AS total_revenue,
    ROUND(AVG(order_totals.order_total), 2)          AS avg_order_value
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN (
    SELECT order_id, SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) AS order_totals ON o.order_id = order_totals.order_id
GROUP BY o.payment_method
ORDER BY avg_order_value DESC;

-- ============================================================
-- Task 14: Find total units sold and revenue per product
--          category (only for Delivered orders).
-- ============================================================
SELECT
    p.category,
    SUM(oi.quantity)                             AS total_units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)   AS total_revenue
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id
INNER JOIN orders o   ON oi.order_id   = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- ============================================================
-- Task 15: Calculate monthly revenue for the year 2024.
-- ============================================================
SELECT
    YEAR(o.order_date)                               AS order_year,
    MONTH(o.order_date)                              AS order_month,
    MONTHNAME(o.order_date)                          AS month_name,
    COUNT(DISTINCT o.order_id)                       AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)       AS monthly_revenue
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
WHERE YEAR(o.order_date) = 2024
  AND o.status != 'Cancelled'
GROUP BY YEAR(o.order_date), MONTH(o.order_date), MONTHNAME(o.order_date)
ORDER BY order_month ASC;

-- ============================================================
-- Task 16: Find the top 5 customers by total lifetime spend
--          (excluding Cancelled orders).
-- ============================================================
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name)       AS full_name,
    c.city,
    c.state,
    COUNT(DISTINCT o.order_id)                   AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)   AS lifetime_spend
FROM customers c
INNER JOIN orders o      ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id   = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.first_name, c.last_name, c.city, c.state
ORDER BY lifetime_spend DESC
LIMIT 5;

-- ============================================================
-- Task 17: Count the number of orders per status and show
--          what percentage each status represents.
-- ============================================================
SELECT
    status,
    COUNT(*)                                        AS order_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- ============================================================
-- Task 18: Find products that have NEVER been ordered
--          using a LEFT JOIN.
-- ============================================================
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    p.stock_quantity
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

-- ============================================================
-- Task 19: Find customers who have placed more than 6 orders
--          (HAVING clause).
-- ============================================================
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.city,
    COUNT(o.order_id)                      AS total_orders
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
HAVING COUNT(o.order_id) > 6
ORDER BY total_orders DESC;

-- ============================================================
-- Task 20: Calculate total revenue generated from each city
--          (JOIN customers → orders → order_items).
-- ============================================================
SELECT
    c.city,
    c.state,
    COUNT(DISTINCT c.customer_id)                AS total_customers,
    COUNT(DISTINCT o.order_id)                   AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)   AS total_revenue
FROM customers c
INNER JOIN orders o       ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY c.city, c.state
ORDER BY total_revenue DESC;
