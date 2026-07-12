# Retail Sales Analysis — SQL Project

A complete, portfolio-ready SQL project simulating a retail business database.  
Built with **MySQL 8.0** | Dataset: **100 customers · 50 products · 500 orders · ~1000 order items**

---

## Project Structure

```
retail sales analysis/
├── schema/
│   └── 01_schema.sql                 ← DDL: 4 tables, PKs, FKs, indexes
├── data/
│   └── 02_seed_data.sql              ← Seed: 100C / 50P / 500O / ~1000OI
├── queries/
│   ├── 03_basic_queries.sql          ← Tasks  1–10 : SELECT, WHERE, ORDER BY
│   ├── 04_joins_aggregations.sql     ← Tasks 11–20 : JOINs, GROUP BY, HAVING
│   ├── 05_subqueries.sql             ← Tasks 21–30 : Scalar, Correlated, EXISTS
│   ├── 06_window_functions.sql       ← Tasks 31–40 : RANK, LAG, LEAD, NTILE
│   ├── 07_views.sql                  ← Tasks 41–45 : 5 Views + queries on views
│   └── 08_procedures_functions.sql   ← Tasks 46–65 : 8 Procedures + 7 Functions
├── docs/
│   ├── tasks.md                      ← All 65 tasks listed with SQL concepts
│   └── report.md                     ← Final project report & insights
└── README.md                         ← This file
```

---

## Schema Design

```
customers (PK: customer_id)
    │
    └──< orders (PK: order_id, FK: customer_id)
              │
              └──< order_items (PK: item_id, FK: order_id, FK: product_id)
                                                                │
                                              products (PK: product_id) >──┘
```

### Tables

| Table | Rows | Description |
|-------|------|-------------|
| `customers` | 100 | Registered customers across 14 Indian cities |
| `products` | 50 | Catalog across 6 categories (Electronics, Clothing, Groceries, Home & Kitchen, Books, Sports) |
| `orders` | 500 | Purchase transactions (Jan 2023 – Dec 2025) |
| `order_items` | ~1000 | Line items linking orders to products |

---

## How to Run

### Prerequisites
- MySQL 8.0+ installed
- MySQL client or MySQL Workbench

### Steps

```sql
-- 1. Run the schema file (creates DB + tables)
SOURCE schema/01_schema.sql;

-- 2. Load seed data
SOURCE data/02_seed_data.sql;

-- 3. Run any query file you want to explore
SOURCE queries/03_basic_queries.sql;
SOURCE queries/04_joins_aggregations.sql;
SOURCE queries/05_subqueries.sql;
SOURCE queries/06_window_functions.sql;
SOURCE queries/07_views.sql;
SOURCE queries/08_procedures_functions.sql;
```

### Via Command Line

```bash
mysql -u root -p < schema/01_schema.sql
mysql -u root -p retail_sales < data/02_seed_data.sql
mysql -u root -p retail_sales < queries/03_basic_queries.sql
```

---

## Query Topics Covered (65 Tasks)

| File | Tasks | Concepts |
|------|-------|---------|
| `03_basic_queries.sql` | 1–10 | SELECT, WHERE, LIKE, ORDER BY, LIMIT, YEAR(), GROUP BY |
| `04_joins_aggregations.sql` | 11–20 | INNER/LEFT JOIN, SUM, AVG, COUNT, HAVING, 3-table joins |
| `05_subqueries.sql` | 21–30 | Scalar, correlated, EXISTS, NOT EXISTS, IN, derived tables |
| `06_window_functions.sql` | 31–40 | RANK, DENSE_RANK, ROW_NUMBER, LAG, LEAD, NTILE, running totals |
| `07_views.sql` | 41–45 | CREATE VIEW, queries on views, reusable logic |
| `08_procedures_functions.sql` | 46–65 | Stored procedures (IN/OUT), user-defined functions, CALL, DELIMITER |

---

## Highlights

- **Relational schema** with proper PKs, FKs, `ON DELETE CASCADE`, and `CHECK` constraints
- **Realistic Indian dataset** — 14 cities, UPI payments, Indian brand names
- **unit_price in order_items** captures price at purchase time (history-safe)
- **65 numbered tasks** with descriptive `-- Task N:` comments in each file
- **8 stored procedures** including parameterized reports and OUT parameters
- **7 user-defined functions** used standalone and embedded in SELECT queries
- **5 named views** providing reusable query logic for dashboards
- **Performance indexes** on FK columns and high-frequency filter columns

---

## Tech Stack

| Tool | Version |
|------|---------|
| Database | MySQL 8.0+ |
| SQL Dialect | MySQL 8.0 (window functions, CTEs, DELIMITER, stored routines) |
| IDE | MySQL Workbench / DBeaver |

---

*Self-project — built from scratch for SQL portfolio purposes. All data is synthetic.*
