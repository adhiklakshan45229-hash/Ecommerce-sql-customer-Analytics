USE ecommerce_analytics;

-- 1. Revenue and order count by month (paid orders only).
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
       COUNT(DISTINCT o.order_id) AS paid_orders,
       ROUND(SUM(p.amount),2) AS collected_revenue
FROM orders o JOIN payments p ON p.order_id=o.order_id
WHERE p.payment_status='PAID'
  AND o.order_status NOT IN ('CANCELLED','RETURNED')
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m')
ORDER BY sales_month;

-- 2. Top 5 customers by lifetime value.
SELECT * FROM customer_order_summary
ORDER BY lifetime_value DESC LIMIT 5;

-- 3. Products ranked by units sold within each category (window function).
WITH product_sales AS (
  SELECT c.category_name, pr.product_id, pr.product_name,
         SUM(oi.quantity) AS units_sold
  FROM products pr
  JOIN categories c ON c.category_id=pr.category_id
  JOIN order_items oi ON oi.product_id=pr.product_id
  JOIN orders o ON o.order_id=oi.order_id
  JOIN payments p ON p.order_id=o.order_id AND p.payment_status='PAID'
  WHERE o.order_status NOT IN ('CANCELLED','RETURNED')
  GROUP BY c.category_name,pr.product_id,pr.product_name
)
SELECT category_name,product_name,units_sold,
       DENSE_RANK() OVER (PARTITION BY category_name ORDER BY units_sold DESC) AS category_rank
FROM product_sales
ORDER BY category_name,category_rank;

-- 4. Customers who have not placed an order in the last 90 days
-- relative to the latest order date in this sample dataset.
WITH latest_data AS (SELECT MAX(order_date) AS max_order_date FROM orders)
SELECT c.customer_id,CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       MAX(o.order_date) AS last_order_date
FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id
CROSS JOIN latest_data d
GROUP BY c.customer_id,c.first_name,c.last_name,d.max_order_date
HAVING MAX(o.order_date) IS NULL
    OR MAX(o.order_date) < DATE_SUB(d.max_order_date,INTERVAL 90 DAY);

-- 5. Repeat customers (at least 2 paid, non-returned/non-cancelled orders).
SELECT c.customer_id,CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       COUNT(DISTINCT o.order_id) AS paid_order_count
FROM customers c
JOIN orders o ON o.customer_id=c.customer_id
JOIN payments p ON p.order_id=o.order_id AND p.payment_status='PAID'
WHERE o.order_status NOT IN ('CANCELLED','RETURNED')
GROUP BY c.customer_id,c.first_name,c.last_name
HAVING COUNT(DISTINCT o.order_id)>=2
ORDER BY paid_order_count DESC;

-- 6. Month-over-month revenue and percentage growth.
WITH monthly AS (
  SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
         SUM(p.amount) AS revenue
  FROM orders o JOIN payments p ON p.order_id=o.order_id
  WHERE p.payment_status='PAID'
    AND o.order_status NOT IN ('CANCELLED','RETURNED')
  GROUP BY DATE_FORMAT(o.order_date,'%Y-%m')
),
with_previous AS (
  SELECT sales_month,revenue,
         LAG(revenue) OVER (ORDER BY sales_month) AS previous_month_revenue
  FROM monthly
)
SELECT sales_month,ROUND(revenue,2) AS revenue,
       ROUND(previous_month_revenue,2) AS previous_month_revenue,
       ROUND(100*(revenue-previous_month_revenue)/NULLIF(previous_month_revenue,0),2) AS growth_pct
FROM with_previous ORDER BY sales_month;

-- 7. Customer lifetime value, calculated from paid payment records.
SELECT c.customer_id,CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       ROUND(SUM(p.amount),2) AS lifetime_value
FROM customers c
JOIN orders o ON o.customer_id=c.customer_id
JOIN payments p ON p.order_id=o.order_id AND p.payment_status='PAID'
WHERE o.order_status NOT IN ('CANCELLED','RETURNED')
GROUP BY c.customer_id,c.first_name,c.last_name
ORDER BY lifetime_value DESC;

-- 8. Category-wise revenue using item-level discounted value.
SELECT cat.category_name,
       ROUND(SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct/100)),2) AS category_revenue
FROM categories cat
JOIN products pr ON pr.category_id=cat.category_id
JOIN order_items oi ON oi.product_id=pr.product_id
JOIN orders o ON o.order_id=oi.order_id
JOIN payments p ON p.order_id=o.order_id AND p.payment_status='PAID'
WHERE o.order_status NOT IN ('CANCELLED','RETURNED')
GROUP BY cat.category_id,cat.category_name
ORDER BY category_revenue DESC;

-- 9. Average rating and number of reviews per product.
SELECT pr.product_name,COUNT(r.review_id) AS review_count,
       ROUND(AVG(r.rating),2) AS average_rating
FROM products pr LEFT JOIN reviews r ON r.product_id=pr.product_id
GROUP BY pr.product_id,pr.product_name
ORDER BY average_rating DESC,review_count DESC;

-- 10. Products with stock below 20.
SELECT product_id,product_name,stock_quantity
FROM products WHERE stock_quantity<20 ORDER BY stock_quantity;

-- 11. Payment success/failure/pending/refund distribution.
SELECT payment_status,COUNT(*) AS payment_count,
       ROUND(SUM(amount),2) AS payment_amount
FROM payments GROUP BY payment_status ORDER BY payment_count DESC;

-- 12. Second-highest priced product in each category (DENSE_RANK).
WITH ranked_products AS (
  SELECT cat.category_name,pr.product_name,pr.unit_price,
         DENSE_RANK() OVER (PARTITION BY cat.category_id ORDER BY pr.unit_price DESC) AS price_rank
  FROM products pr JOIN categories cat ON cat.category_id=pr.category_id
)
SELECT category_name,product_name,unit_price
FROM ranked_products WHERE price_rank=2 ORDER BY category_name;

-- 13. Average order value for paid, completed/non-returned orders.
SELECT ROUND(AVG(p.amount),2) AS average_order_value
FROM orders o JOIN payments p ON p.order_id=o.order_id
WHERE p.payment_status='PAID'
  AND o.order_status NOT IN ('CANCELLED','RETURNED');

-- 14. Revenue by shipping city.
SELECT o.shipping_city,COUNT(DISTINCT o.order_id) AS paid_orders,
       ROUND(SUM(p.amount),2) AS revenue
FROM orders o JOIN payments p ON p.order_id=o.order_id
WHERE p.payment_status='PAID'
  AND o.order_status NOT IN ('CANCELLED','RETURNED')
GROUP BY o.shipping_city ORDER BY revenue DESC;

-- 15. Customers whose total paid spend exceeds the average customer spend.
WITH customer_spend AS (
  SELECT c.customer_id,CONCAT(c.first_name,' ',c.last_name) AS customer_name,
         COALESCE(SUM(CASE WHEN p.payment_status='PAID'
                       AND o.order_status NOT IN ('CANCELLED','RETURNED')
                      THEN p.amount ELSE 0 END),0) AS spend
  FROM customers c
  LEFT JOIN orders o ON o.customer_id=c.customer_id
  LEFT JOIN payments p ON p.order_id=o.order_id
  GROUP BY c.customer_id,c.first_name,c.last_name
)
SELECT customer_id,customer_name,ROUND(spend,2) AS spend
FROM customer_spend
WHERE spend > (SELECT AVG(spend) FROM customer_spend)
ORDER BY spend DESC;
