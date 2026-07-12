-- ============================================================
--  RETAIL SALES ANALYSIS
--  File       : 08_procedures_functions.sql
--  Description: 15 tasks — 8 stored procedures and 7
--               user-defined functions with CALL/SELECT demos.
--  Dialect    : MySQL 8.0+
--  Author     : Tushar
--  Date       : Jun 2026
-- ============================================================

USE retail_sales;

-- Change delimiter so MySQL parses procedure bodies correctly
DELIMITER $$

-- ============================================================
--  STORED PROCEDURE 1: sp_get_customer_orders
--  Returns all orders for a given customer_id.
-- ============================================================
DROP PROCEDURE IF EXISTS sp_get_customer_orders$$
CREATE PROCEDURE sp_get_customer_orders(IN p_customer_id INT)
BEGIN
    SELECT
        o.order_id,
        o.order_date,
        o.status,
        o.payment_method,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS order_total
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.customer_id = p_customer_id
    GROUP BY o.order_id, o.order_date, o.status, o.payment_method
    ORDER BY o.order_date DESC;
END$$

-- ============================================================
--  STORED PROCEDURE 2: sp_revenue_by_date_range
--  Returns total revenue between two dates.
-- ============================================================
DROP PROCEDURE IF EXISTS sp_revenue_by_date_range$$
CREATE PROCEDURE sp_revenue_by_date_range(
    IN  p_start_date DATE,
    IN  p_end_date   DATE,
    OUT p_total_revenue DECIMAL(15,2)
)
BEGIN
    SELECT
        ROUND(SUM(oi.quantity * oi.unit_price), 2)
    INTO p_total_revenue
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_date BETWEEN p_start_date AND p_end_date
      AND o.status != 'Cancelled';
END$$

-- ============================================================
--  STORED PROCEDURE 3: sp_update_order_status
--  Updates the status of an existing order.
-- ============================================================
DROP PROCEDURE IF EXISTS sp_update_order_status$$
CREATE PROCEDURE sp_update_order_status(
    IN p_order_id INT,
    IN p_new_status ENUM('Pending','Shipped','Delivered','Cancelled')
)
BEGIN
    IF EXISTS (SELECT 1 FROM orders WHERE order_id = p_order_id) THEN
        UPDATE orders
        SET status = p_new_status
        WHERE order_id = p_order_id;
        SELECT CONCAT('Order ', p_order_id, ' updated to "', p_new_status, '"') AS result;
    ELSE
        SELECT CONCAT('Order ', p_order_id, ' not found.') AS result;
    END IF;
END$$

-- ============================================================
--  STORED PROCEDURE 4: sp_low_stock_products
--  Lists products whose stock_quantity is below a threshold.
-- ============================================================
DROP PROCEDURE IF EXISTS sp_low_stock_products$$
CREATE PROCEDURE sp_low_stock_products(IN p_threshold INT)
BEGIN
    SELECT
        product_id,
        product_name,
        category,
        stock_quantity,
        supplier
    FROM products
    WHERE stock_quantity < p_threshold
    ORDER BY stock_quantity ASC;
END$$

-- ============================================================
--  STORED PROCEDURE 5: sp_top_customers
--  Returns top N customers by lifetime spend.
-- ============================================================
DROP PROCEDURE IF EXISTS sp_top_customers$$
CREATE PROCEDURE sp_top_customers(IN p_n INT)
BEGIN
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name)       AS full_name,
        c.city,
        COUNT(DISTINCT o.order_id)                   AS total_orders,
        ROUND(SUM(oi.quantity * oi.unit_price), 2)   AS lifetime_spend
    FROM customers c
    INNER JOIN orders o       ON c.customer_id = o.customer_id
    INNER JOIN order_items oi ON o.order_id    = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY c.customer_id, c.first_name, c.last_name, c.city
    ORDER BY lifetime_spend DESC
    LIMIT p_n;
END$$

-- ============================================================
--  STORED PROCEDURE 6: sp_category_summary
--  Returns sales summary grouped by product category.
-- ============================================================
DROP PROCEDURE IF EXISTS sp_category_summary$$
CREATE PROCEDURE sp_category_summary()
BEGIN
    SELECT
        p.category,
        COUNT(DISTINCT p.product_id)                     AS product_count,
        SUM(oi.quantity)                                 AS total_units_sold,
        ROUND(SUM(oi.quantity * oi.unit_price), 2)       AS total_revenue,
        ROUND(AVG(oi.unit_price), 2)                     AS avg_unit_price,
        COUNT(DISTINCT oi.order_id)                      AS total_orders
    FROM products p
    LEFT JOIN order_items oi ON p.product_id = oi.product_id
    LEFT JOIN orders o       ON oi.order_id  = o.order_id
        AND o.status != 'Cancelled'
    GROUP BY p.category
    ORDER BY total_revenue DESC;
END$$

-- ============================================================
--  STORED PROCEDURE 7: sp_monthly_report
--  Generates a full monthly sales report for a given year/month.
-- ============================================================
DROP PROCEDURE IF EXISTS sp_monthly_report$$
CREATE PROCEDURE sp_monthly_report(IN p_year INT, IN p_month INT)
BEGIN
    -- Summary line
    SELECT
        p_year                                           AS report_year,
        p_month                                          AS report_month,
        MONTHNAME(MAKEDATE(p_year, 1) + INTERVAL (p_month - 1) MONTH)
                                                         AS month_name,
        COUNT(DISTINCT o.order_id)                       AS total_orders,
        COUNT(DISTINCT o.customer_id)                    AS unique_customers,
        ROUND(SUM(oi.quantity * oi.unit_price), 2)       AS total_revenue,
        ROUND(AVG(oi.unit_price * oi.quantity), 2)       AS avg_order_value
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    WHERE YEAR(o.order_date)  = p_year
      AND MONTH(o.order_date) = p_month
      AND o.status != 'Cancelled';

    -- Top 5 products that month
    SELECT
        p.product_name,
        p.category,
        SUM(oi.quantity)                                 AS units_sold,
        ROUND(SUM(oi.quantity * oi.unit_price), 2)       AS revenue
    FROM orders o
    INNER JOIN order_items oi ON o.order_id    = oi.order_id
    INNER JOIN products p     ON oi.product_id = p.product_id
    WHERE YEAR(o.order_date)  = p_year
      AND MONTH(o.order_date) = p_month
      AND o.status != 'Cancelled'
    GROUP BY p.product_name, p.category
    ORDER BY revenue DESC
    LIMIT 5;
END$$

-- ============================================================
--  STORED PROCEDURE 8: sp_customer_reorder_analysis
--  Shows average days between consecutive orders per customer.
-- ============================================================
DROP PROCEDURE IF EXISTS sp_customer_reorder_analysis$$
CREATE PROCEDURE sp_customer_reorder_analysis()
BEGIN
    SELECT
        customer_id,
        full_name,
        total_orders,
        ROUND(avg_days_between_orders, 1) AS avg_days_between_orders
    FROM (
        SELECT
            o.customer_id,
            CONCAT(c.first_name, ' ', c.last_name) AS full_name,
            COUNT(o.order_id)                      AS total_orders,
            AVG(DATEDIFF(
                o.order_date,
                LAG(o.order_date) OVER (PARTITION BY o.customer_id ORDER BY o.order_date)
            ))                                     AS avg_days_between_orders
        FROM orders o
        INNER JOIN customers c ON o.customer_id = c.customer_id
        GROUP BY o.customer_id, c.first_name, c.last_name
        HAVING COUNT(o.order_id) > 1
    ) AS reorder_data
    ORDER BY avg_days_between_orders ASC
    LIMIT 20;
END$$

-- ============================================================
--  USER-DEFINED FUNCTION 1: fn_get_customer_full_name
--  Returns 'First Last' name for a given customer_id.
-- ============================================================
DROP FUNCTION IF EXISTS fn_get_customer_full_name$$
CREATE FUNCTION fn_get_customer_full_name(p_customer_id INT)
RETURNS VARCHAR(101)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_name VARCHAR(101);
    SELECT CONCAT(first_name, ' ', last_name)
    INTO   v_name
    FROM   customers
    WHERE  customer_id = p_customer_id;
    RETURN IFNULL(v_name, 'Unknown Customer');
END$$

-- ============================================================
--  USER-DEFINED FUNCTION 2: fn_calculate_order_total
--  Returns the total monetary value of a given order_id.
-- ============================================================
DROP FUNCTION IF EXISTS fn_calculate_order_total$$
CREATE FUNCTION fn_calculate_order_total(p_order_id INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(12,2);
    SELECT ROUND(SUM(quantity * unit_price), 2)
    INTO   v_total
    FROM   order_items
    WHERE  order_id = p_order_id;
    RETURN IFNULL(v_total, 0.00);
END$$

-- ============================================================
--  USER-DEFINED FUNCTION 3: fn_get_order_count
--  Returns total number of orders placed by a customer.
-- ============================================================
DROP FUNCTION IF EXISTS fn_get_order_count$$
CREATE FUNCTION fn_get_order_count(p_customer_id INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_count INT;
    SELECT COUNT(*)
    INTO   v_count
    FROM   orders
    WHERE  customer_id = p_customer_id;
    RETURN IFNULL(v_count, 0);
END$$

-- ============================================================
--  USER-DEFINED FUNCTION 4: fn_is_premium_customer
--  Returns 1 if customer lifetime spend > ₹1,00,000, else 0.
-- ============================================================
DROP FUNCTION IF EXISTS fn_is_premium_customer$$
CREATE FUNCTION fn_is_premium_customer(p_customer_id INT)
RETURNS TINYINT(1)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_spend DECIMAL(15,2);
    SELECT ROUND(SUM(oi.quantity * oi.unit_price), 2)
    INTO   v_spend
    FROM   orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    WHERE  o.customer_id = p_customer_id
      AND  o.status != 'Cancelled';
    RETURN IF(IFNULL(v_spend, 0) > 100000, 1, 0);
END$$

-- ============================================================
--  USER-DEFINED FUNCTION 5: fn_get_product_revenue
--  Returns total revenue generated by a product (Delivered only).
-- ============================================================
DROP FUNCTION IF EXISTS fn_get_product_revenue$$
CREATE FUNCTION fn_get_product_revenue(p_product_id INT)
RETURNS DECIMAL(15,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_revenue DECIMAL(15,2);
    SELECT ROUND(SUM(oi.quantity * oi.unit_price), 2)
    INTO   v_revenue
    FROM   order_items oi
    INNER JOIN orders o ON oi.order_id = o.order_id
    WHERE  oi.product_id = p_product_id
      AND  o.status != 'Cancelled';
    RETURN IFNULL(v_revenue, 0.00);
END$$

-- ============================================================
--  USER-DEFINED FUNCTION 6: fn_get_discounted_price
--  Returns discounted price given a product_id and discount %.
-- ============================================================
DROP FUNCTION IF EXISTS fn_get_discounted_price$$
CREATE FUNCTION fn_get_discounted_price(
    p_product_id   INT,
    p_discount_pct DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_price    DECIMAL(10,2);
    DECLARE v_discount DECIMAL(10,2);
    SELECT price INTO v_price FROM products WHERE product_id = p_product_id;
    SET v_discount = IFNULL(v_price, 0) * (p_discount_pct / 100);
    RETURN ROUND(IFNULL(v_price, 0) - v_discount, 2);
END$$

-- ============================================================
--  USER-DEFINED FUNCTION 7: fn_days_since_last_order
--  Returns the number of days since a customer's last order.
-- ============================================================
DROP FUNCTION IF EXISTS fn_days_since_last_order$$
CREATE FUNCTION fn_days_since_last_order(p_customer_id INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_last_date DATE;
    SELECT MAX(order_date)
    INTO   v_last_date
    FROM   orders
    WHERE  customer_id = p_customer_id;
    RETURN DATEDIFF(CURDATE(), v_last_date);
END$$

DELIMITER ;

-- ============================================================
--  DEMO CALLS  (Task 46 – 65)
-- ============================================================

-- Task 46: Get all orders for customer_id = 5
CALL sp_get_customer_orders(5);

-- Task 47: Get revenue between two dates (OUT param)
CALL sp_revenue_by_date_range('2024-01-01', '2024-06-30', @rev);
SELECT @rev AS revenue_jan_jun_2024;

-- Task 48: Update order_id 10 to 'Delivered'
CALL sp_update_order_status(10, 'Delivered');

-- Task 49: Show products with stock below 40
CALL sp_low_stock_products(40);

-- Task 50: Show top 10 customers by spend
CALL sp_top_customers(10);

-- Task 51: Get category-wise sales summary
CALL sp_category_summary();

-- Task 52: Generate monthly report for March 2024
CALL sp_monthly_report(2024, 3);

-- Task 53: Show customer reorder intervals (top 20)
CALL sp_customer_reorder_analysis();

-- Task 54: Get full name of customer_id = 15
SELECT fn_get_customer_full_name(15) AS customer_name;

-- Task 55: Calculate total value of order_id = 45
SELECT fn_calculate_order_total(45) AS order_total;

-- Task 56: How many orders has customer_id = 1 placed?
SELECT fn_get_order_count(1) AS order_count;

-- Task 57: Is customer_id = 3 a premium customer?
SELECT fn_is_premium_customer(3) AS is_premium;

-- Task 58: Total revenue from product_id = 1 (Samsung Galaxy)
SELECT fn_get_product_revenue(1) AS product_revenue;

-- Task 59: Discounted price for product_id = 4 at 15% off
SELECT fn_get_discounted_price(4, 15.00) AS discounted_price;

-- Task 60: Days since customer_id = 7 last ordered
SELECT fn_days_since_last_order(7) AS days_since_last_order;

-- ============================================================
--  BONUS: Demonstrate using functions in a SELECT query
-- ============================================================

-- Task 61: Show all customers with their premium status and
--          days since their last order
SELECT
    customer_id,
    fn_get_customer_full_name(customer_id) AS full_name,
    fn_get_order_count(customer_id)        AS total_orders,
    fn_is_premium_customer(customer_id)    AS is_premium,
    fn_days_since_last_order(customer_id)  AS days_inactive
FROM customers
ORDER BY fn_is_premium_customer(customer_id) DESC,
         fn_days_since_last_order(customer_id) ASC
LIMIT 20;
