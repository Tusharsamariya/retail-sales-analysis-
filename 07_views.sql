-- ============================================================
--  RETAIL SALES ANALYSIS
--  File       : 07_views.sql
--  Description: Creates 5 reusable views and includes 5
--               query tasks that use those views.
--  Dialect    : MySQL 8.0+
--  Author     : Tushar
--  Date       : Jun 2026
-- ============================================================

USE retail_sales;

-- ============================================================
--  VIEW 1: vw_customer_summary
--  Combines customer info with their order count and total spend.
-- ============================================================
CREATE OR REPLACE VIEW vw_customer_summary AS
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name)       AS full_name,
    c.email,
    c.city,
    c.state,
    c.gender,
    c.age,
    c.join_date,
    COUNT(DISTINCT o.order_id)                   AS total_orders,
    SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END)
                                                 AS cancelled_orders,
    ROUND(SUM(
        CASE WHEN o.status != 'Cancelled'
             THEN oi.quantity * oi.unit_price ELSE 0
        END
    ), 2)                                        AS lifetime_spend
FROM customers c
LEFT JOIN orders o       ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id    = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name,
         c.email, c.city, c.state, c.gender, c.age, c.join_date;

-- ============================================================
--  VIEW 2: vw_product_sales
--  Aggregates total units sold and revenue per product.
-- ============================================================
CREATE OR REPLACE VIEW vw_product_sales AS
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price               AS listed_price,
    p.stock_quantity,
    p.supplier,
    COALESCE(SUM(oi.quantity), 0)                          AS total_units_sold,
    ROUND(COALESCE(SUM(oi.quantity * oi.unit_price), 0), 2) AS total_revenue,
    COUNT(DISTINCT oi.order_id)                            AS times_ordered
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o       ON oi.order_id  = o.order_id
    AND o.status != 'Cancelled'
GROUP BY p.product_id, p.product_name, p.category,
         p.price, p.stock_quantity, p.supplier;

-- ============================================================
--  VIEW 3: vw_monthly_revenue
--  Monthly revenue aggregated across all years.
-- ============================================================
CREATE OR REPLACE VIEW vw_monthly_revenue AS
SELECT
    YEAR(o.order_date)                               AS yr,
    MONTH(o.order_date)                              AS mo,
    MONTHNAME(o.order_date)                          AS month_name,
    COUNT(DISTINCT o.order_id)                       AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)       AS monthly_revenue
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY YEAR(o.order_date), MONTH(o.order_date), MONTHNAME(o.order_date);

-- ============================================================
--  VIEW 4: vw_order_details
--  Full denormalized order detail — customer + items + products.
-- ============================================================
CREATE OR REPLACE VIEW vw_order_details AS
SELECT
    o.order_id,
    o.order_date,
    o.status,
    o.payment_method,
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city,
    c.state,
    oi.item_id,
    p.product_id,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    ROUND(oi.quantity * oi.unit_price, 2)  AS line_total
FROM orders o
INNER JOIN customers   c  ON o.order_id    = o.order_id
    AND c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id    = oi.order_id
INNER JOIN products    p  ON oi.product_id = p.product_id;

-- ============================================================
--  VIEW 5: vw_cancelled_orders
--  All cancelled orders enriched with customer city info.
-- ============================================================
CREATE OR REPLACE VIEW vw_cancelled_orders AS
SELECT
    o.order_id,
    o.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city,
    c.state,
    o.order_date,
    o.payment_method,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS cancelled_order_value
FROM orders o
INNER JOIN customers   c  ON o.customer_id = c.customer_id
INNER JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status = 'Cancelled'
GROUP BY o.order_id, o.customer_id, c.first_name, c.last_name,
         c.city, c.state, o.order_date, o.payment_method;

-- ============================================================
-- Task 41 (using vw_customer_summary): Find the top 10
--          customers by lifetime spend.
-- ============================================================
SELECT
    customer_id,
    full_name,
    city,
    state,
    total_orders,
    lifetime_spend
FROM vw_customer_summary
ORDER BY lifetime_spend DESC
LIMIT 10;

-- ============================================================
-- Task 42 (using vw_product_sales): Get the top-selling
--          product in each category by units sold.
-- ============================================================
SELECT
    category,
    product_name,
    total_units_sold,
    total_revenue
FROM (
    SELECT
        category,
        product_name,
        total_units_sold,
        total_revenue,
        RANK() OVER (PARTITION BY category ORDER BY total_units_sold DESC) AS rnk
    FROM vw_product_sales
) AS ranked
WHERE rnk = 1
ORDER BY total_units_sold DESC;

-- ============================================================
-- Task 43 (using vw_monthly_revenue): Find months where
--          revenue was above the overall monthly average.
-- ============================================================
SELECT
    yr,
    month_name,
    monthly_revenue,
    ROUND((SELECT AVG(monthly_revenue) FROM vw_monthly_revenue), 2)
                    AS overall_avg_monthly_revenue,
    ROUND(monthly_revenue -
          (SELECT AVG(monthly_revenue) FROM vw_monthly_revenue), 2)
                    AS above_avg_by
FROM vw_monthly_revenue
WHERE monthly_revenue > (SELECT AVG(monthly_revenue) FROM vw_monthly_revenue)
ORDER BY monthly_revenue DESC;

-- ============================================================
-- Task 44 (using vw_order_details): Get full order details
--          for customer_id = 1.
-- ============================================================
SELECT
    order_id,
    order_date,
    status,
    payment_method,
    product_name,
    category,
    quantity,
    unit_price,
    line_total
FROM vw_order_details
WHERE customer_id = 1
ORDER BY order_date, order_id;

-- ============================================================
-- Task 45 (using vw_cancelled_orders): Count cancellations
--          and total value lost per city.
-- ============================================================
SELECT
    city,
    state,
    COUNT(order_id)                           AS total_cancellations,
    ROUND(SUM(cancelled_order_value), 2)      AS total_value_lost
FROM vw_cancelled_orders
GROUP BY city, state
ORDER BY total_cancellations DESC;
