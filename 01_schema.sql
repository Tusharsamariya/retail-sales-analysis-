-- ============================================================
--  RETAIL SALES ANALYSIS
--  File       : 01_schema.sql
--  Description: Creates the database and all four tables with
--               primary keys, foreign keys, and constraints.
--  Dialect    : MySQL 8.0+
--  Author     : Tushar
--  Date       : Jun 2026
-- ============================================================

-- Drop and recreate the database for a clean slate
DROP DATABASE IF EXISTS retail_sales;
CREATE DATABASE retail_sales
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE retail_sales;

-- ============================================================
--  TABLE 1: customers
--  Stores information about 100 registered customers.
-- ============================================================
CREATE TABLE customers (
    customer_id   INT            NOT NULL AUTO_INCREMENT,
    first_name    VARCHAR(50)    NOT NULL,
    last_name     VARCHAR(50)    NOT NULL,
    email         VARCHAR(100)   NOT NULL,
    phone         VARCHAR(15),
    city          VARCHAR(50)    NOT NULL,
    state         VARCHAR(50)    NOT NULL,
    join_date     DATE           NOT NULL,
    age           INT            NOT NULL CHECK (age BETWEEN 18 AND 80),
    gender        ENUM('M','F','Other') NOT NULL,

    PRIMARY KEY (customer_id),
    UNIQUE KEY uq_customer_email (email)
);

-- ============================================================
--  TABLE 2: products
--  Catalog of 50 products across 6 retail categories.
-- ============================================================
CREATE TABLE products (
    product_id      INT              NOT NULL AUTO_INCREMENT,
    product_name    VARCHAR(100)     NOT NULL,
    category        VARCHAR(50)      NOT NULL,
    price           DECIMAL(10, 2)   NOT NULL CHECK (price > 0),
    stock_quantity  INT              NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    supplier        VARCHAR(100)     NOT NULL,

    PRIMARY KEY (product_id)
);

-- ============================================================
--  TABLE 3: orders
--  500 orders placed by customers.
--  Each order belongs to one customer.
-- ============================================================
CREATE TABLE orders (
    order_id        INT    NOT NULL AUTO_INCREMENT,
    customer_id     INT    NOT NULL,
    order_date      DATE   NOT NULL,
    status          ENUM('Pending','Shipped','Delivered','Cancelled') NOT NULL DEFAULT 'Pending',
    payment_method  ENUM('Credit Card','Debit Card','UPI','Cash')     NOT NULL,

    PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- ============================================================
--  TABLE 4: order_items
--  Line items linking each order to one or more products.
--  Acts as the junction / bridge table between orders and products.
-- ============================================================
CREATE TABLE order_items (
    item_id     INT              NOT NULL AUTO_INCREMENT,
    order_id    INT              NOT NULL,
    product_id  INT              NOT NULL,
    quantity    INT              NOT NULL DEFAULT 1 CHECK (quantity > 0),
    unit_price  DECIMAL(10, 2)   NOT NULL CHECK (unit_price > 0),

    PRIMARY KEY (item_id),
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id) REFERENCES orders (order_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id) REFERENCES products (product_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- ============================================================
--  INDEXES (for query performance)
-- ============================================================
CREATE INDEX idx_orders_customer   ON orders      (customer_id);
CREATE INDEX idx_orders_date       ON orders      (order_date);
CREATE INDEX idx_orders_status     ON orders      (status);
CREATE INDEX idx_items_order       ON order_items (order_id);
CREATE INDEX idx_items_product     ON order_items (product_id);
CREATE INDEX idx_products_category ON products    (category);
CREATE INDEX idx_customers_state   ON customers   (state);

-- ============================================================
--  VERIFY SCHEMA
-- ============================================================
SHOW TABLES;
DESCRIBE customers;
DESCRIBE products;
DESCRIBE orders;
DESCRIBE order_items;
