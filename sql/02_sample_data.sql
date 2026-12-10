USE ecommerce_analytics;

INSERT INTO customers (first_name,last_name,email,city,state,signup_date) VALUES
('Aarav','Sharma','aarav.sharma@example.com','Coimbatore','Tamil Nadu','2025-01-10'),
('Diya','Nair','diya.nair@example.com','Kochi','Kerala','2025-01-15'),
('Ishaan','Reddy','ishaan.reddy@example.com','Hyderabad','Telangana','2025-02-02'),
('Meera','Iyer','meera.iyer@example.com','Chennai','Tamil Nadu','2025-02-18'),
('Kabir','Patel','kabir.patel@example.com','Bengaluru','Karnataka','2025-03-01'),
('Ananya','Das','ananya.das@example.com','Kolkata','West Bengal','2025-03-12'),
('Vikram','Rao','vikram.rao@example.com','Pune','Maharashtra','2025-04-05'),
('Sara','Khan','sara.khan@example.com','Mumbai','Maharashtra','2025-04-20'),
('Arjun','Menon','arjun.menon@example.com','Nagercoil','Tamil Nadu','2025-05-11'),
('Nila','Joseph','nila.joseph@example.com','Madurai','Tamil Nadu','2025-06-09');

INSERT INTO categories (category_name) VALUES
('Electronics'),('Fashion'),('Home & Kitchen'),('Books'),('Fitness');

INSERT INTO products (category_id,product_name,unit_price,stock_quantity) VALUES
(1,'Wireless Headphones',2499.00,45),
(1,'Bluetooth Speaker',1899.00,30),
(1,'Smart Watch',3999.00,18),
(2,'Running Shoes',2799.00,40),
(2,'Cotton T-Shirt',699.00,100),
(2,'Backpack',1499.00,35),
(3,'Mixer Grinder',3299.00,20),
(3,'Desk Lamp',899.00,55),
(4,'SQL Fundamentals',599.00,70),
(4,'Python Programming',749.00,60),
(5,'Yoga Mat',799.00,50),
(5,'Adjustable Dumbbell Set',4499.00,12);

INSERT INTO orders (customer_id,order_date,order_status,shipping_city) VALUES
(1,'2025-01-20 10:15:00','DELIVERED','Coimbatore'),
(2,'2025-02-05 14:30:00','DELIVERED','Kochi'),
(3,'2025-02-19 09:10:00','DELIVERED','Hyderabad'),
(1,'2025-03-02 18:45:00','DELIVERED','Coimbatore'),
(4,'2025-03-15 11:00:00','DELIVERED','Chennai'),
(5,'2025-04-01 16:20:00','SHIPPED','Bengaluru'),
(6,'2025-04-12 12:05:00','DELIVERED','Kolkata'),
(7,'2025-05-08 13:40:00','DELIVERED','Pune'),
(8,'2025-06-17 17:25:00','DELIVERED','Mumbai'),
(9,'2025-07-03 10:00:00','DELIVERED','Nagercoil'),
(10,'2025-08-21 19:15:00','CANCELLED','Madurai'),
(2,'2025-09-09 08:55:00','DELIVERED','Kochi'),
(3,'2025-10-11 15:35:00','RETURNED','Hyderabad'),
(5,'2025-11-23 20:10:00','DELIVERED','Bengaluru'),
(1,'2025-12-04 09:25:00','DELIVERED','Coimbatore'),
(6,'2025-12-19 14:10:00','DELIVERED','Kolkata'),
(7,'2026-01-07 11:45:00','PLACED','Pune'),
(8,'2026-01-18 16:00:00','DELIVERED','Mumbai');

INSERT INTO order_items (order_id,product_id,quantity,unit_price,discount_pct) VALUES
(1,1,1,2499,5),(1,9,1,599,0),
(2,4,1,2799,10),(2,5,2,699,0),
(3,3,1,3999,5),(3,8,1,899,0),
(4,2,1,1899,0),(4,10,1,749,5),
(5,7,1,3299,10),(5,8,2,899,0),
(6,6,1,1499,0),(6,11,1,799,0),
(7,5,3,699,5),(7,9,2,599,0),
(8,12,1,4499,8),(8,4,1,2799,0),
(9,1,1,2499,0),(9,2,1,1899,5),
(10,10,1,749,0),(10,11,2,799,0),
(11,3,1,3999,0),
(12,4,1,2799,5),(12,6,1,1499,0),
(13,12,1,4499,0),
(14,3,1,3999,10),(14,5,2,699,0),
(15,1,1,2499,5),(15,9,1,599,0),
(16,7,1,3299,0),(16,8,1,899,0),
(17,2,1,1899,0),
(18,12,1,4499,5),(18,11,1,799,0);

INSERT INTO payments (order_id,payment_date,payment_method,payment_status,amount) VALUES
(1,'2025-01-20 10:16:00','UPI','PAID',2973.05),
(2,'2025-02-05 14:32:00','CARD','PAID',3917.10),
(3,'2025-02-19 09:12:00','UPI','PAID',4698.05),
(4,'2025-03-02 18:47:00','WALLET','PAID',2610.55),
(5,'2025-03-15 11:02:00','CARD','PAID',4767.10),
(6,'2025-04-01 16:22:00','COD','PENDING',2298.00),
(7,'2025-04-12 12:07:00','UPI','PAID',3181.15),
(8,'2025-05-08 13:42:00','CARD','PAID',6938.08),
(9,'2025-06-17 17:27:00','UPI','PAID',4293.05),
(10,'2025-07-03 10:02:00','NET_BANKING','PAID',2347.00),
(11,NULL,'UPI','FAILED',3999.00),
(12,'2025-09-09 08:57:00','CARD','PAID',4158.05),
(13,'2025-10-11 15:37:00','CARD','REFUNDED',4499.00),
(14,'2025-11-23 20:12:00','UPI','PAID',5397.10),
(15,'2025-12-04 09:27:00','UPI','PAID',2973.05),
(16,'2025-12-19 14:12:00','CARD','PAID',4198.00),
(17,NULL,'COD','PENDING',1899.00),
(18,'2026-01-18 16:02:00','CARD','PAID',5073.05);

INSERT INTO reviews (customer_id,product_id,rating,review_date,review_text) VALUES
(1,1,5,'2025-01-25','Clear sound and good battery'),
(1,9,4,'2025-01-26','Useful introduction'),
(2,4,4,'2025-02-12','Comfortable for daily use'),
(3,3,5,'2025-02-25','Good features for the price'),
(4,7,3,'2025-03-22','Works well but noisy'),
(6,5,4,'2025-04-18','Good fabric'),
(7,12,5,'2025-05-15','Solid build quality'),
(8,1,4,'2025-06-22','Good audio'),
(9,10,5,'2025-07-10','Easy to follow'),
(2,6,3,'2025-09-15','Could use more compartments'),
(5,3,4,'2025-11-28','Battery life is decent'),
(6,7,2,'2025-12-22','Expected better performance');
