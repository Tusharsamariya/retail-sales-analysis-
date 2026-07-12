# Retail Sales Analysis — Task File

> **Project:** Retail Sales SQL Project  
> **Author:** Tushar  
> **Period:** Jun 2026 – Jul 2026  
> **Total Tasks:** 65  
> **Files:** 7 SQL query files + 1 schema + 1 seed data

---

## File Map

| File | Topic | Tasks |
|------|-------|-------|
| `schema/01_schema.sql` | DDL — Tables, PKs, FKs, Indexes | — |
| `data/02_seed_data.sql` | Seed data — 100C / 50P / 500O / ~1000OI | — |
| `queries/03_basic_queries.sql` | Basic SELECT, WHERE, ORDER BY | 1–10 |
| `queries/04_joins_aggregations.sql` | JOINs, GROUP BY, HAVING | 11–20 |
| `queries/05_subqueries.sql` | Subqueries (scalar, correlated, EXISTS) | 21–30 |
| `queries/06_window_functions.sql` | Window functions (RANK, LAG, LEAD) | 31–40 |
| `queries/07_views.sql` | Views + queries on views | 41–45 |
| `queries/08_procedures_functions.sql` | Stored procedures + UDFs + demos | 46–65 |

---

## Task 1–10: Basic Queries (`03_basic_queries.sql`)

| # | Task Description | SQL Concepts |
|---|-----------------|--------------|
| 1 | List all customers with full name and email, sorted by last name | `SELECT`, `CONCAT`, `ORDER BY` |
| 2 | Find all Electronics products sorted by price descending | `WHERE`, `ORDER BY DESC` |
| 3 | Show orders placed on or after Jan 1, 2025 | `WHERE >=`, `DATE` |
| 4 | Find all customers from Maharashtra state | `WHERE state =` |
| 5 | List top 10 most expensive products | `ORDER BY`, `LIMIT` |
| 6 | Find all Cancelled orders with date and payment method | `WHERE status =` |
| 7 | Show customers who joined in 2022 | `YEAR()`, `WHERE` |
| 8 | Find products with stock quantity below 50 (low stock alert) | `WHERE <`, `ORDER BY ASC` |
| 9 | List all unique cities with customer count per city | `GROUP BY`, `COUNT` |
| 10 | Show the last 20 orders paid via UPI | `WHERE`, `ORDER BY`, `LIMIT` |

---

## Tasks 11–20: Joins & Aggregations (`04_joins_aggregations.sql`)

| # | Task Description | SQL Concepts |
|---|-----------------|--------------|
| 11 | Total revenue per order (JOIN orders + order_items) | `INNER JOIN`, `SUM`, `GROUP BY` |
| 12 | Full name of each customer and their total order count | `LEFT JOIN`, `COUNT`, `GROUP BY` |
| 13 | Average order value grouped by payment method | `INNER JOIN`, `AVG`, nested aggregation |
| 14 | Total units sold and revenue per product category (Delivered only) | 3-table `JOIN`, `WHERE`, `SUM` |
| 15 | Monthly revenue for year 2024 | `YEAR()`, `MONTH()`, `MONTHNAME()`, `GROUP BY` |
| 16 | Top 5 customers by lifetime spend (excluding Cancelled) | 3-table `JOIN`, `WHERE !=`, `LIMIT` |
| 17 | Count of orders per status with percentage share | `GROUP BY`, `COUNT`, window `SUM() OVER()` |
| 18 | Products that have never been ordered | `LEFT JOIN`, `WHERE IS NULL` |
| 19 | Customers who placed more than 6 orders | `GROUP BY`, `HAVING COUNT > 6` |
| 20 | Revenue per city (customers → orders → order_items) | 3-table `JOIN`, `GROUP BY city` |

---

## Tasks 21–30: Subqueries (`05_subqueries.sql`)

| # | Task Description | SQL Concepts |
|---|-----------------|--------------|
| 21 | Customers with more orders than average (subquery in HAVING) | `AVG`, derived table, `HAVING > subquery` |
| 22 | Products priced above the overall average price | Scalar subquery in `WHERE` |
| 23 | Customers who have never placed any order | `NOT EXISTS` subquery |
| 24 | Orders containing at least one Electronics product | `EXISTS` with correlated subquery |
| 25 | Most expensive product in each category | Correlated subquery `WHERE price = MAX(...)` |
| 26 | Customers whose total spend exceeds ₹1,00,000 | `IN` with aggregation subquery |
| 27 | Second-highest revenue-generating product | Nested `LIMIT` + derived table |
| 28 | Orders placed by customers from Delhi | `IN` with city filter subquery |
| 29 | Products ordered more than 30 times in total | Derived table with `HAVING SUM > 30` |
| 30 | Customers who ordered in both 2023 and 2024 | Two `IN` subqueries (set intersection) |

---

## Tasks 31–40: Window Functions (`06_window_functions.sql`)

| # | Task Description | SQL Concepts |
|---|-----------------|--------------|
| 31 | Rank customers by total spend | `RANK()`, `DENSE_RANK()` OVER ORDER BY |
| 32 | Running (cumulative) total of revenue over time | `SUM() OVER (ORDER BY date ROWS UNBOUNDED)` |
| 33 | Previous order date for each customer | `LAG()` PARTITION BY customer |
| 34 | Next order date for each customer | `LEAD()` PARTITION BY customer |
| 35 | Sequential order number within each customer's history | `ROW_NUMBER()` PARTITION BY customer |
| 36 | Divide customers into 4 spend quartiles with labels | `NTILE(4)`, `CASE` for tier labels |
| 37 | 3-month rolling average of monthly revenue | `AVG() OVER (ROWS BETWEEN 2 PRECEDING ...)` |
| 38 | Rank products by revenue within their category | `RANK()` PARTITION BY category |
| 39 | Month-over-month revenue change (absolute + % change) | `LAG()` on monthly aggregation |
| 40 | Cumulative revenue % contribution per customer | `SUM() OVER (ORDER BY spend)` |

---

## Tasks 41–45: Views (`07_views.sql`)

### Views Created

| View Name | Description |
|-----------|-------------|
| `vw_customer_summary` | Customer info + total orders + lifetime spend |
| `vw_product_sales` | Product info + total units sold + revenue |
| `vw_monthly_revenue` | Monthly aggregated revenue across all years |
| `vw_order_details` | Denormalized: customer + order + product in one row |
| `vw_cancelled_orders` | Cancelled orders with customer city and order value |

### Queries on Views

| # | Task Description | View Used |
|---|-----------------|-----------|
| 41 | Top 10 customers by lifetime spend | `vw_customer_summary` |
| 42 | Top-selling product in each category by units sold | `vw_product_sales` |
| 43 | Months where revenue was above overall monthly average | `vw_monthly_revenue` |
| 44 | Full order details for a specific customer | `vw_order_details` |
| 45 | Cancellations and total value lost per city | `vw_cancelled_orders` |

---

## Tasks 46–65: Stored Procedures & Functions (`08_procedures_functions.sql`)

### Stored Procedures (8)

| # | Procedure / Demo | Purpose |
|---|-----------------|---------|
| 46 | `CALL sp_get_customer_orders(5)` | All orders for customer_id = 5 |
| 47 | `CALL sp_revenue_by_date_range('2024-01-01', '2024-06-30', @rev)` | Revenue in a date range (OUT param) |
| 48 | `CALL sp_update_order_status(10, 'Delivered')` | Update an order's status |
| 49 | `CALL sp_low_stock_products(40)` | Products with stock < 40 |
| 50 | `CALL sp_top_customers(10)` | Top 10 customers by spend |
| 51 | `CALL sp_category_summary()` | Category-wise sales dashboard |
| 52 | `CALL sp_monthly_report(2024, 3)` | Monthly report: summary + top 5 products |
| 53 | `CALL sp_customer_reorder_analysis()` | Avg days between orders per customer |

### User-Defined Functions (7)

| # | Function Call | Purpose |
|---|--------------|---------|
| 54 | `fn_get_customer_full_name(15)` | Returns `'First Last'` for customer |
| 55 | `fn_calculate_order_total(45)` | Returns total value of an order |
| 56 | `fn_get_order_count(1)` | Returns total order count per customer |
| 57 | `fn_is_premium_customer(3)` | Returns 1 if spend > ₹1,00,000 |
| 58 | `fn_get_product_revenue(1)` | Total revenue from a product |
| 59 | `fn_get_discounted_price(4, 15.00)` | Discounted price given % off |
| 60 | `fn_days_since_last_order(7)` | Days since last order |

### Combined Function Demo

| # | Demo Query |
|---|-----------|
| 61 | All customers with `full_name`, `total_orders`, `is_premium`, `days_inactive` |

---

## Dataset Summary

| Entity | Count |
|--------|-------|
| Customers | 100 |
| Products | 50 |
| Orders | 500 |
| Order Items | ~1000 |
| Cities Covered | 14 |
| Product Categories | 6 |
| Date Range | Jan 2023 – Dec 2025 |
