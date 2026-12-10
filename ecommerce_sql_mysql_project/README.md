# E-Commerce Sales & Customer Analytics (MySQL)

An intermediate-level SQL portfolio project that models a small online store and answers business questions about sales, customers, products, payments, inventory and reviews.

## Tech stack
- MySQL 8.0+
- SQL (DDL, DML, joins, aggregations, CTEs, subqueries, window functions, views, indexes)

## Project structure
```text
ecommerce-sql-mysql/
├── README.md
└── sql/
    ├── 01_schema.sql
    ├── 02_sample_data.sql
    └── 03_analysis_queries.sql
```

## Database design
The database contains seven related tables:
- `customers`: customer profile and signup information
- `categories`: product categories
- `products`: catalog, price and stock
- `orders`: order header, date, status and shipping city
- `order_items`: products, quantities and discounts per order
- `payments`: payment method, status and amount
- `reviews`: customer product ratings and comments

Primary keys and foreign keys enforce relationships. Unique constraints prevent duplicate emails and duplicate product lines in an order. CHECK constraints validate prices, quantities, discounts and ratings. Indexes support common date, customer, product and category lookups.

## Setup and run
1. Install MySQL 8.0+ and open MySQL Workbench or a MySQL terminal.
2. Run `sql/01_schema.sql`.
3. Run `sql/02_sample_data.sql`.
4. Run individual queries from `sql/03_analysis_queries.sql`.

Example terminal commands:
```bash
mysql -u root -p < sql/01_schema.sql
mysql -u root -p < sql/02_sample_data.sql
```
Then open `03_analysis_queries.sql` in MySQL Workbench and execute the queries.

## Business questions answered
1. What is monthly collected revenue?
2. Which five customers have the highest lifetime value?
3. Which products sell best within each category?
4. Which customers have not ordered recently?
5. Who are the repeat customers?
6. How does revenue change month over month?
7. What is customer lifetime value?
8. Which categories generate the most revenue?
9. Which products have the best customer ratings?
10. Which products need inventory replenishment?
11. What is the distribution of payment outcomes?
12. What is the second most expensive product in each category?
13. What is the average order value?
14. Which shipping cities generate the most revenue?
15. Which customers spend more than the average customer?

## SQL concepts demonstrated
- `INNER JOIN`, `LEFT JOIN`
- `GROUP BY`, `HAVING`, aggregate functions
- CTEs (`WITH`)
- Window functions: `DENSE_RANK()`, `LAG()`
- Scalar and correlated subqueries
- `CASE`, `COALESCE`, `NULLIF`
- Views and indexes
- Constraints, primary keys and foreign keys

## Important metric definitions
- **Collected revenue:** paid payment amounts for orders not marked cancelled or returned.
- **Customer lifetime value (CLV):** sum of qualifying paid order payment amounts per customer in this sample.
- **Category revenue:** sum of discounted order-item line values for qualifying paid orders.
- **Month-over-month growth:** percentage change from the prior month with available sales data.
- **Inactive customer:** no order in the 90 days before the latest order date in this sample dataset.

The sample payment amounts are seeded for demonstration. In a production system, totals should be calculated from order lines and reconciled with payment, shipping, tax, refund and currency records.

## Limitations and possible improvements
- The sample dataset is intentionally small and synthetic; it does not represent real customer data.
- Add returns/refunds as separate transaction records rather than only a payment status.
- Add tax, shipping fee, coupon and currency fields for more realistic financial reporting.
- Add a calendar table and larger generated dataset for robust trend analysis.
- Add automated tests for reconciliation between order totals and payments.

## Interview explanation (short)
"I designed a normalized e-commerce database in MySQL with seven related tables for customers, products, categories, orders, order items, payments and reviews. I used primary and foreign keys, constraints and indexes to maintain data integrity. Then I wrote analytical SQL using joins, CTEs, subqueries and window functions to calculate customer lifetime value, monthly revenue growth, repeat customers, category performance and product rankings. I also created reusable views for customer and monthly sales summaries."

## Author
Add your name, GitHub profile and project date here before publishing.
