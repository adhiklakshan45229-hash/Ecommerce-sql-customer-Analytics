# Interview preparation notes

## 60-second project walkthrough
"I built an E-Commerce Sales & Customer Analytics database using MySQL 8.0. The schema has seven tables: customers, categories, products, orders, order_items, payments and reviews. I used primary and foreign keys, unique and check constraints, plus indexes to improve integrity and query performance. I populated the schema with synthetic sample data and wrote 15 business queries. These cover revenue trends, customer lifetime value, repeat buyers, category performance, product rankings, inventory alerts and payment outcomes. I used joins and aggregations for reporting, CTEs to make multi-step analysis readable, and window functions such as DENSE_RANK and LAG for ranking and month-over-month comparisons."

## Likely questions and answers

### 1. Why did you separate orders and order_items?
An order can contain multiple products. Keeping the order header separate from its line items avoids repeating order-level data and supports a one-to-many relationship.

### 2. Why store unit_price in order_items when products already has unit_price?
The product's current price can change. The order item stores the price charged at the time of purchase, preserving historical accuracy.

### 3. What is the difference between WHERE and HAVING?
WHERE filters rows before grouping. HAVING filters groups after GROUP BY, often using aggregate expressions.

### 4. What is a CTE?
A Common Table Expression is a named temporary result set defined with WITH. It improves readability and lets a complex query be broken into logical steps.

### 5. What is a window function?
It calculates a value across related rows without collapsing them into one row per group. DENSE_RANK ranks products within categories; LAG accesses the previous month's revenue.

### 6. Difference between ROW_NUMBER, RANK and DENSE_RANK?
ROW_NUMBER gives each row a unique sequential number. RANK gives ties the same rank and leaves gaps. DENSE_RANK gives ties the same rank without gaps.

### 7. Why use LEFT JOIN for customer summaries?
It keeps customers even if they have no orders. An INNER JOIN would remove customers without matching orders.

### 8. What is an index and its trade-off?
An index can speed up filtering, joins and sorting on indexed columns. It consumes storage and can slow inserts, updates and deletes because the index must also be maintained.

### 9. What is normalization?
Normalization organizes data to reduce duplication and update anomalies. For example, category names are stored once in categories and referenced by category_id from products.

### 10. How did you calculate CLV?
For this exercise, CLV is the sum of paid payment amounts for a customer's orders that are not cancelled or returned. A real business may define CLV differently and may include margin, refunds, acquisition cost and a time horizon.

### 11. Why use DECIMAL instead of FLOAT for money?
DECIMAL stores exact fixed-point values and avoids binary floating-point rounding errors in financial calculations.

### 12. How would you improve performance on a much larger database?
Check EXPLAIN plans, index join/filter columns selectively, avoid unnecessary SELECT *, filter early where appropriate, maintain statistics, and consider partitioning large time-based tables after measuring the workload.

## Be ready to explain
- The relationship between orders and order_items.
- Why historical unit price is stored in order_items.
- Why cancelled and returned orders are excluded from revenue.
- The difference between collected revenue and item-level sales value.
- How the 90-day inactive-customer threshold is calculated.
- How LAG and DENSE_RANK work.

Do not claim that the dataset is real or that the queries were tested on production data. It is a synthetic portfolio project. Run the scripts yourself and be prepared to explain each query.
