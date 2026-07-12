-- ============================================================
--  RETAIL SALES ANALYSIS
--  File       : 05_subqueries.sql
--  Description: 10 tasks covering scalar subqueries, correlated
--               subqueries, EXISTS, IN, and derived tables.
--  Dialect    : MySQL 8.0+
--  Author     : Tushar
--  Date       : Jun 2026
-- ============================================================

USE retail_sales;

-- ============================================================
-- Task 21: Find all customers who have placed more orders
--          than the average number of orders per customer.
-- ============================================================
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.city,
    COUNT(o.order_id)                      AS total_orders
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
HAVING COUNT(o.order_id) > (
    SELECT AVG(order_count)
    FROM (
        SELECT customer_id, COUNT(*) AS order_count
        FROM orders
        GROUP BY customer_id
    ) AS avg_orders
)
ORDER BY total_orders DESC;

-- ============================================================
-- Task 22: List all products priced above the overall average
--          product price (scalar subquery).
-- ============================================================
SELECT
    product_id,
    product_name,
    category,
    price,
    ROUND(price - (SELECT AVG(price) FROM products), 2) AS above_avg_by
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- ============================================================
-- Task 23: Find customers who have NEVER placed any order
--          (using NOT EXISTS).
-- ============================================================
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.email,
    c.city,
    c.join_date
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- ============================================================
-- Task 24: Find all orders that contain at least one
--          Electronics product (using EXISTS).
-- ============================================================
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    o.payment_method
FROM orders o
WHERE EXISTS (
    SELECT 1
    FROM order_items oi
    INNER JOIN products p ON oi.product_id = p.product_id
    WHERE oi.order_id = o.order_id
      AND p.category  = 'Electronics'
)
ORDER BY o.order_date DESC
LIMIT 20;

-- ============================================================
-- Task 25: Find the most expensive product in each category
--          (correlated subquery).
-- ============================================================
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
WHERE p.price = (
    SELECT MAX(p2.price)
    FROM products p2
    WHERE p2.category = p.category
)
ORDER BY p.price DESC;

-- ============================================================
-- Task 26: Find customers whose total lifetime spend is above
--          ₹1,00,000 (subquery in WHERE via IN).
-- ============================================================
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.city,
    c.state
FROM customers c
WHERE c.customer_id IN (
    SELECT o.customer_id
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY o.customer_id
    HAVING SUM(oi.quantity * oi.unit_price) > 100000
)
ORDER BY c.last_name;

-- ============================================================
-- Task 27: Find the second highest revenue-generating product
--          (using subquery with LIMIT/OFFSET).
-- ============================================================
SELECT
    product_id,
    product_name,
    category,
    total_revenue
FROM (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
    FROM products p
    INNER JOIN order_items oi ON p.product_id = oi.product_id
    INNER JOIN orders o       ON oi.order_id  = o.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY p.product_id, p.product_name, p.category
    ORDER BY total_revenue DESC
    LIMIT 2
) AS top2
ORDER BY total_revenue ASC
LIMIT 1;

-- ============================================================
-- Task 28: Find all orders placed by customers from Delhi
--          (subquery with IN on city filter).
-- ============================================================
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    o.payment_method
FROM orders o
WHERE o.customer_id IN (
    SELECT customer_id
    FROM customers
    WHERE city = 'Delhi'
)
ORDER BY o.order_date DESC;

-- ============================================================
-- Task 29: Find products that have been ordered more than
--          30 times in total (subquery with GROUP BY).
-- ============================================================
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    prod_stats.total_qty_sold
FROM products p
INNER JOIN (
    SELECT
        product_id,
        SUM(quantity) AS total_qty_sold
    FROM order_items
    GROUP BY product_id
    HAVING SUM(quantity) > 30
) AS prod_stats ON p.product_id = prod_stats.product_id
ORDER BY prod_stats.total_qty_sold DESC;

-- ============================================================
-- Task 30: Find customers who placed orders in BOTH 2023
--          and 2024 (set logic using subqueries).
-- ============================================================
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.city
FROM customers c
WHERE c.customer_id IN (
    SELECT DISTINCT customer_id
    FROM orders
    WHERE YEAR(order_date) = 2023
)
AND c.customer_id IN (
    SELECT DISTINCT customer_id
    FROM orders
    WHERE YEAR(order_date) = 2024
)
ORDER BY c.last_name;
