-- ============================================================
--  RETAIL SALES ANALYSIS
--  File       : 06_window_functions.sql
--  Description: 10 tasks covering RANK, DENSE_RANK,
--               ROW_NUMBER, LAG, LEAD, NTILE, and running
--               totals using window functions.
--  Dialect    : MySQL 8.0+
--  Author     : Tushar
--  Date       : Jun 2026
-- ============================================================

USE retail_sales;

-- ============================================================
-- Task 31: Rank customers by total lifetime spend using
--          RANK() and DENSE_RANK() (excluding Cancelled orders).
-- ============================================================
SELECT
    customer_id,
    full_name,
    city,
    lifetime_spend,
    RANK()       OVER (ORDER BY lifetime_spend DESC) AS spend_rank,
    DENSE_RANK() OVER (ORDER BY lifetime_spend DESC) AS spend_dense_rank
FROM (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name)       AS full_name,
        c.city,
        ROUND(SUM(oi.quantity * oi.unit_price), 2)   AS lifetime_spend
    FROM customers c
    INNER JOIN orders o       ON c.customer_id = o.customer_id
    INNER JOIN order_items oi ON o.order_id    = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY c.customer_id, c.first_name, c.last_name, c.city
) AS customer_spend
ORDER BY spend_rank;

-- ============================================================
-- Task 32: Calculate the running (cumulative) total of
--          revenue over time using SUM() OVER (ORDER BY date).
-- ============================================================
SELECT
    order_date,
    daily_revenue,
    ROUND(SUM(daily_revenue) OVER (ORDER BY order_date
          ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW), 2)
                                                AS running_total_revenue
FROM (
    SELECT
        o.order_date,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS daily_revenue
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY o.order_date
) AS daily_totals
ORDER BY order_date;

-- ============================================================
-- Task 33: For each customer, show their previous order date
--          using LAG() window function.
-- ============================================================
SELECT
    o.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    o.order_id,
    o.order_date                           AS current_order_date,
    LAG(o.order_date) OVER (
        PARTITION BY o.customer_id
        ORDER BY o.order_date
    )                                      AS previous_order_date,
    DATEDIFF(
        o.order_date,
        LAG(o.order_date) OVER (
            PARTITION BY o.customer_id ORDER BY o.order_date
        )
    )                                      AS days_since_last_order
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.customer_id, o.order_date;

-- ============================================================
-- Task 34: For each customer, show their next order date
--          using LEAD() window function.
-- ============================================================
SELECT
    o.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    o.order_id,
    o.order_date                           AS current_order_date,
    LEAD(o.order_date) OVER (
        PARTITION BY o.customer_id
        ORDER BY o.order_date
    )                                      AS next_order_date
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.customer_id, o.order_date;

-- ============================================================
-- Task 35: Assign a sequential row number to each order
--          within each customer's order history
--          (ROW_NUMBER PARTITION BY customer_id).
-- ============================================================
SELECT
    o.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    o.order_id,
    o.order_date,
    o.status,
    ROW_NUMBER() OVER (
        PARTITION BY o.customer_id
        ORDER BY o.order_date
    )                                      AS order_sequence_no
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.customer_id, o.order_date;

-- ============================================================
-- Task 36: Divide customers into 4 quartiles (NTILE) based
--          on their total lifetime spend.
-- ============================================================
SELECT
    customer_id,
    full_name,
    city,
    lifetime_spend,
    NTILE(4) OVER (ORDER BY lifetime_spend ASC) AS spend_quartile,
    CASE NTILE(4) OVER (ORDER BY lifetime_spend ASC)
        WHEN 1 THEN 'Bronze'
        WHEN 2 THEN 'Silver'
        WHEN 3 THEN 'Gold'
        WHEN 4 THEN 'Platinum'
    END                                         AS customer_tier
FROM (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name)     AS full_name,
        c.city,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS lifetime_spend
    FROM customers c
    INNER JOIN orders o       ON c.customer_id = o.customer_id
    INNER JOIN order_items oi ON o.order_id    = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY c.customer_id, c.first_name, c.last_name, c.city
) AS spend_data
ORDER BY lifetime_spend DESC;

-- ============================================================
-- Task 37: Calculate a 3-month rolling average of monthly
--          revenue across all years.
-- ============================================================
SELECT
    yr,
    mo,
    month_name,
    monthly_revenue,
    ROUND(AVG(monthly_revenue) OVER (
        ORDER BY yr, mo
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2)                           AS rolling_3month_avg
FROM (
    SELECT
        YEAR(o.order_date)                               AS yr,
        MONTH(o.order_date)                              AS mo,
        MONTHNAME(o.order_date)                          AS month_name,
        ROUND(SUM(oi.quantity * oi.unit_price), 2)       AS monthly_revenue
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY YEAR(o.order_date), MONTH(o.order_date), MONTHNAME(o.order_date)
) AS monthly
ORDER BY yr, mo;

-- ============================================================
-- Task 38: Rank products by revenue within their category
--          (RANK() PARTITION BY category).
-- ============================================================
SELECT
    category,
    product_name,
    total_revenue,
    RANK() OVER (
        PARTITION BY category
        ORDER BY total_revenue DESC
    )       AS rank_in_category
FROM (
    SELECT
        p.category,
        p.product_name,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
    FROM products p
    INNER JOIN order_items oi ON p.product_id = oi.product_id
    INNER JOIN orders o       ON oi.order_id  = o.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY p.category, p.product_name
) AS product_revenue
ORDER BY category, rank_in_category;

-- ============================================================
-- Task 39: Find the month-over-month revenue change using LAG
--          on monthly revenue (revenue difference & % change).
-- ============================================================
SELECT
    yr,
    month_name,
    monthly_revenue,
    prev_month_revenue,
    ROUND(monthly_revenue - prev_month_revenue, 2)           AS revenue_change,
    ROUND(
        (monthly_revenue - prev_month_revenue)
        / NULLIF(prev_month_revenue, 0) * 100, 2
    )                                                        AS pct_change
FROM (
    SELECT
        YEAR(o.order_date)                               AS yr,
        MONTH(o.order_date)                              AS mo,
        MONTHNAME(o.order_date)                          AS month_name,
        ROUND(SUM(oi.quantity * oi.unit_price), 2)       AS monthly_revenue,
        LAG(ROUND(SUM(oi.quantity * oi.unit_price), 2))
            OVER (ORDER BY YEAR(o.order_date), MONTH(o.order_date))
                                                         AS prev_month_revenue
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY YEAR(o.order_date), MONTH(o.order_date), MONTHNAME(o.order_date)
) AS monthly_with_lag
ORDER BY yr, mo;

-- ============================================================
-- Task 40: Calculate each customer's cumulative revenue
--          percentage contribution to overall sales.
-- ============================================================
SELECT
    customer_id,
    full_name,
    city,
    lifetime_spend,
    ROUND(
        SUM(lifetime_spend) OVER (ORDER BY lifetime_spend DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
        / SUM(lifetime_spend) OVER () * 100,
    2)                             AS cumulative_pct
FROM (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name)       AS full_name,
        c.city,
        ROUND(SUM(oi.quantity * oi.unit_price), 2)   AS lifetime_spend
    FROM customers c
    INNER JOIN orders o       ON c.customer_id = o.customer_id
    INNER JOIN order_items oi ON o.order_id    = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY c.customer_id, c.first_name, c.last_name, c.city
) AS cust_spend
ORDER BY lifetime_spend DESC;
