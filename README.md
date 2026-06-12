# 🛒 E-Commerce Database Management System (SQL)

This repository contains the database schema and complex analytical business queries designed for an e-commerce platform. The project demonstrates advanced relational database logic, table relationships (`JOIN` operations), data aggregation (`GROUP BY` philosophy), and business intelligence reporting.

---

## 🛠️ Tech Stack
* **Database Engine:** MySQL / PostgreSQL
* **Language:** SQL (Structured Query Language)

---

## 📐 Database Schema & Architecture
The system is built on top of four interconnected tables adhering to relational integrity:
1. `customers` — Stores user profiles (Primary Key: `id`)
2. `products` — Inventory items and pricing data (Primary Key: `id`)
3. `orders` — Order headers linking users to purchases (Foreign Key: `customer_id`)
4. `order_items` — Junction table storing transaction details, quantities, and historical prices (Foreign Keys: `order_id`, `product_id`)

---

## 📊 Analytical Core Queries (Key Implementations)
The project solves critical business use cases using highly optimized, standard-compliant SQL queries:

* **Customer Metrics:** Calculates total items purchased and the exact amount spent by each customer using `SUM()`, `JOIN`, and strict multi-column `GROUP BY` execution to avoid `ONLY_FULL_GROUP_BY` engine errors.
* **Temporal Filtering:** Extracts detailed product and order specifications specifically placed within the year 2024 using date extraction functions.
* **Churn & Marketing Analysis:** Identifies inactive users who have never placed an order using an efficient `LEFT JOIN ... WHERE table.id IS NULL` pattern to handle virtual nulls.
* **Top Performers:** Ranks and extracts the Top 5 customers based on aggregate order volume utilizing `ORDER BY ... DESC` and `LIMIT` clauses.

---

## 🚀 Getting Started

1. Clone the repository to your local machine:
   ```bash
   git clone [https://github.com/bayramovh062-ui/sql_task](https://github.com/bayramovh062-ui/sql_task)

2. Open the .sql scripts in your preferred SQL client (e.g., DBeaver, MySQL Workbench, DataGrip).

3. Execute the schema definitions first, populate the mock data, and run the analytical queries.