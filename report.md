# Retail Sales Analysis — Final Project Report

> **Author:** Tushar  
> **Period:** Jun 2026 – Jul 2026  
> **Tech Stack:** MySQL 8.0  
> **Dataset:** 100 customers · 50 products · 500 orders · ~1000 order items

---

## 1. Project Overview

This project simulates the backend database of a mid-sized Indian retail business. The goal was to design a normalized relational schema, populate it with realistic transactional data, and write a comprehensive set of SQL queries covering the full spectrum of analytical SQL — from basic filtering to advanced window functions and procedural programming.

The project demonstrates skills in:
- Relational database design (schema, PKs, FKs, indexes)
- Data modelling and normalization
- Analytical SQL (aggregations, joins, subqueries)
- Advanced SQL (window functions, CTEs, stored procedures, views)

---

## 2. Database Schema

### Entity-Relationship Overview

```
customers (1) ──────< orders (many)
                           │
                           └──────< order_items (many) >────── products (1)
```

### Tables

#### `customers` — 100 rows
Stores registered customer information.

| Column | Type | Constraint |
|--------|------|-----------|
| customer_id | INT | PRIMARY KEY, AUTO_INCREMENT |
| first_name | VARCHAR(50) | NOT NULL |
| last_name | VARCHAR(50) | NOT NULL |
| email | VARCHAR(100) | NOT NULL, UNIQUE |
| phone | VARCHAR(15) | |
| city | VARCHAR(50) | NOT NULL |
| state | VARCHAR(50) | NOT NULL |
| join_date | DATE | NOT NULL |
| age | INT | CHECK 18–80 |
| gender | ENUM('M','F','Other') | NOT NULL |

#### `products` — 50 rows
Product catalog across 6 categories.

| Column | Type | Constraint |
|--------|------|-----------|
| product_id | INT | PRIMARY KEY, AUTO_INCREMENT |
| product_name | VARCHAR(100) | NOT NULL |
| category | VARCHAR(50) | NOT NULL |
| price | DECIMAL(10,2) | NOT NULL, CHECK > 0 |
| stock_quantity | INT | DEFAULT 0, CHECK >= 0 |
| supplier | VARCHAR(100) | NOT NULL |

#### `orders` — 500 rows
Customer purchase transactions.

| Column | Type | Constraint |
|--------|------|-----------|
| order_id | INT | PRIMARY KEY, AUTO_INCREMENT |
| customer_id | INT | FK → customers |
| order_date | DATE | NOT NULL |
| status | ENUM | Pending / Shipped / Delivered / Cancelled |
| payment_method | ENUM | Credit Card / Debit Card / UPI / Cash |

#### `order_items` — ~1000 rows
Junction table linking orders to products (supports multi-item orders).

| Column | Type | Constraint |
|--------|------|-----------|
| item_id | INT | PRIMARY KEY, AUTO_INCREMENT |
| order_id | INT | FK → orders (CASCADE DELETE) |
| product_id | INT | FK → products (RESTRICT) |
| quantity | INT | NOT NULL, CHECK > 0 |
| unit_price | DECIMAL(10,2) | NOT NULL (snapshot at purchase time) |

### Design Decisions

1. **4 tables instead of 3:** A proper retail schema requires `order_items` as a bridge table. Without it, a single order can only contain one product — which breaks real-world modelling.
2. **unit_price in order_items:** Price is snapshotted at the time of purchase. This ensures historical accuracy even if the product price changes later.
3. **ENUM for status and payment:** Constrains data to valid values at the DB level without needing a lookup table.
4. **ON DELETE CASCADE on order_items:** Deleting an order automatically removes its line items — referential integrity without orphan rows.
5. **Indexes:** Added on all foreign key columns and frequently filtered columns (`order_date`, `status`, `category`, `state`) to optimize query performance.

---

## 3. Dataset Characteristics

### Customer Distribution

| City | State | Count |
|------|-------|-------|
| Mumbai | Maharashtra | 15 |
| Delhi | Delhi | 10 |
| Bangalore | Karnataka | 10 |
| Chennai | Tamil Nadu | 7 |
| Hyderabad | Telangana | 8 |
| Pune | Maharashtra | 7 |
| Kolkata | West Bengal | 6 |
| Jaipur | Rajasthan | 6 |
| Ahmedabad | Gujarat | 6 |
| Surat | Gujarat | 5 |
| Lucknow | Uttar Pradesh | 5 |
| Chandigarh | Punjab | 4 |
| Indore | Madhya Pradesh | 4 |
| Kochi | Kerala | 4 |
| Coimbatore | Tamil Nadu | 3 |

### Product Categories

| Category | Products | Price Range |
|----------|---------|-------------|
| Electronics | 10 | ₹1,299 – ₹42,999 |
| Clothing | 10 | ₹499 – ₹2,999 |
| Groceries | 8 | ₹55 – ₹699 |
| Home & Kitchen | 8 | ₹599 – ₹6,999 |
| Books | 7 | ₹199 – ₹349 |
| Sports | 7 | ₹199 – ₹3,999 |

### Order Distribution

| Period | Orders |
|--------|--------|
| 2023 | ~170 |
| 2024 | ~185 |
| 2025 | ~145 |

| Status | Approx % |
|--------|---------|
| Delivered | 60% |
| Cancelled | 20% |
| Shipped | 12% |
| Pending | 8% |

| Payment Method | Approx % |
|----------------|---------|
| UPI | 40% |
| Credit Card | 25% |
| Debit Card | 20% |
| Cash | 15% |

---

## 4. Query Coverage

### Techniques Covered

| Technique | Tasks |
|-----------|-------|
| Basic SELECT, WHERE, LIKE, ORDER BY, LIMIT | 1–10 |
| INNER / LEFT / RIGHT JOIN | 11–20 |
| GROUP BY, HAVING, Aggregates (SUM, AVG, COUNT) | 11–20 |
| Scalar subquery | 22 |
| NOT EXISTS / EXISTS | 23, 24 |
| Correlated subquery | 25 |
| Derived table | 21, 27 |
| IN with subquery | 26, 28, 29, 30 |
| RANK, DENSE_RANK | 31, 38 |
| Running totals (SUM OVER ROWS) | 32, 40 |
| LAG / LEAD | 33, 34, 39 |
| ROW_NUMBER | 35 |
| NTILE | 36 |
| Rolling average (ROWS BETWEEN) | 37 |
| CREATE VIEW | 07_views.sql |
| Stored Procedures (IN/OUT params) | 46–53 |
| User-Defined Functions | 54–60 |
| Functions in SELECT | 61 |

---

## 5. Key Insights (Sample Results)

Based on the data patterns designed into the dataset:

1. **Electronics dominates revenue** — High unit prices (₹1,299–₹42,999) make it the top revenue category despite lower order quantities.
2. **UPI is the most popular payment method** — Reflecting modern Indian retail trends (~40% of orders).
3. **Mumbai and Bangalore generate the highest revenue** — Due to higher number of customers and order frequency.
4. **Q4 (Oct–Dec) consistently shows higher order volumes** — Seasonal spikes around Diwali and year-end shopping.
5. **Lenovo Laptop (product_id=4) and Samsung Galaxy (product_id=1)** — Highest individual revenue contributors.
6. **~20% cancellation rate** — Realistically high, offering cancellation analysis opportunities.

---

## 6. How to Run

```bash
# Step 1: Start MySQL server
mysql -u root -p

# Step 2: Run schema (creates DB + tables)
SOURCE path/to/schema/01_schema.sql;

# Step 3: Insert seed data
SOURCE path/to/data/02_seed_data.sql;

# Step 4: Run any query file
SOURCE path/to/queries/03_basic_queries.sql;
```

Or run via MySQL Workbench by opening each `.sql` file and executing.

---

## 7. Project Files

```
retail sales analysis/
├── schema/
│   └── 01_schema.sql          # DDL: 4 tables, PKs, FKs, indexes
├── data/
│   └── 02_seed_data.sql       # 100 customers, 50 products, 500 orders, ~1000 items
├── queries/
│   ├── 03_basic_queries.sql        # Tasks  1–10
│   ├── 04_joins_aggregations.sql   # Tasks 11–20
│   ├── 05_subqueries.sql           # Tasks 21–30
│   ├── 06_window_functions.sql     # Tasks 31–40
│   ├── 07_views.sql                # Tasks 41–45
│   └── 08_procedures_functions.sql # Tasks 46–65
├── docs/
│   ├── tasks.md               # All 65 tasks listed & described
│   └── report.md              # This file
└── README.md                  # Setup & project overview
```

---

*This project was built entirely from scratch as part of a self-learning SQL portfolio initiative. All data is synthetic and generated for educational purposes.*
