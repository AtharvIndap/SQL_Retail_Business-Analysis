
-- =====================================================
-- PROJECT: RETAIL BUSINESS DATA ANALYSIS
-- DATABASE: retail_business_db
-- TOOL: MYSQL
-- =====================================================

-- 1. DATABASE CREATION

DROP DATABASE IF EXISTS retail_business_db;
CREATE DATABASE retail_business_db;
USE retail_business_db;


-- 2. CREATE TABLES

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50),
    registration_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    cost_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE NOT NULL,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- 3. INSERT CUSTOMERS

INSERT INTO customers
(customer_name, city, state, registration_date)
VALUES
('Aarav Sharma', 'Mumbai', 'Maharashtra', '2024-01-10'),
('Priya Nair', 'Pune', 'Maharashtra', '2024-02-15'),
('Rohan Kulkarni', 'Bengaluru', 'Karnataka', '2024-03-20'),
('Ananya Iyer', 'Chennai', 'Tamil Nadu', '2024-04-05'),
('Vikram Verma', 'Delhi', 'Delhi', '2024-05-12'),
('Sneha Deshmukh', 'Mumbai', 'Maharashtra', '2024-06-18'),
('Rahul Patil', 'Nashik', 'Maharashtra', '2024-07-22'),
('Neha Gupta', 'Jaipur', 'Rajasthan', '2024-08-09'),
('Karan Mehta', 'Ahmedabad', 'Gujarat', '2024-09-14'),
('Isha Shah', 'Surat', 'Gujarat', '2024-10-25');


-- 4. INSERT PRODUCTS

INSERT INTO products
(product_name, category, price, cost_price)
VALUES
('Laptop', 'Electronics', 65000, 50000),
('Smartphone', 'Electronics', 25000, 18000),
('Headphones', 'Accessories', 3000, 1500),
('Keyboard', 'Accessories', 1500, 800),
('Office Chair', 'Furniture', 8000, 5000),
('Desk', 'Furniture', 12000, 8000),
('Monitor', 'Electronics', 18000, 13000),
('Mouse', 'Accessories', 1000, 400),
('Printer', 'Electronics', 15000, 11000),
('Bookshelf', 'Furniture', 6000, 3500);


-- 5. INSERT ORDERS

INSERT INTO orders
(customer_id, order_date, order_status)
VALUES
(1, '2025-01-05', 'Delivered'),
(2, '2025-01-10', 'Delivered'),
(3, '2025-01-15', 'Delivered'),
(4, '2025-02-02', 'Delivered'),
(5, '2025-02-12', 'Cancelled'),
(6, '2025-02-18', 'Delivered'),
(7, '2025-03-05', 'Delivered'),
(8, '2025-03-12', 'Pending'),
(9, '2025-03-20', 'Delivered'),
(10, '2025-04-01', 'Delivered'),
(1, '2025-04-15', 'Delivered'),
(2, '2025-05-10', 'Delivered'),
(3, '2025-05-18', 'Delivered'),
(4, '2025-06-02', 'Delivered'),
(5, '2025-06-15', 'Delivered');


-- 6. INSERT ORDER ITEMS

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 65000),
(1, 3, 2, 3000),
(2, 2, 1, 25000),
(2, 4, 2, 1500),
(3, 5, 1, 8000),
(3, 8, 2, 1000),
(4, 7, 2, 18000),
(4, 3, 1, 3000),
(5, 1, 1, 65000),
(6, 6, 1, 12000),
(6, 10, 2, 6000),
(7, 9, 1, 15000),
(7, 8, 3, 1000),
(8, 2, 2, 25000),
(9, 1, 1, 65000),
(9, 7, 1, 18000),
(10, 3, 3, 3000),
(10, 4, 2, 1500),
(11, 2, 2, 25000),
(11, 3, 1, 3000),
(12, 5, 2, 8000),
(12, 8, 2, 1000),
(13, 1, 1, 65000),
(13, 4, 3, 1500),
(14, 6, 2, 12000),
(14, 10, 1, 6000),
(15, 9, 2, 15000),
(15, 3, 2, 3000);


-- =====================================================
-- 7. BUSINESS DATA ANALYSIS QUERIES
-- =====================================================


-- QUERY 1: TOTAL BUSINESS REVENUE

SELECT
    ROUND(SUM(oi.quantity * oi.unit_price), 2)
    AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered';


-- QUERY 2: TOTAL NUMBER OF ORDERS

SELECT
    COUNT(*) AS total_orders
FROM orders
WHERE order_status = 'Delivered';


-- QUERY 3: TOTAL CUSTOMERS

SELECT
    COUNT(*) AS total_customers
FROM customers;


-- QUERY 4: TOP 5 BEST-SELLING PRODUCTS

SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 5;


-- QUERY 5: REVENUE BY PRODUCT CATEGORY

SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;


-- QUERY 6: MONTHLY SALES ANALYSIS

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;


-- QUERY 7: TOP 5 HIGH-VALUE CUSTOMERS

SELECT
    c.customer_name,
    c.city,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spending DESC
LIMIT 5;


-- QUERY 8: PROFIT ANALYSIS

SELECT
    p.product_name,
    SUM(oi.quantity * (oi.unit_price - p.cost_price))
    AS total_profit
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_profit DESC;


-- QUERY 9: ORDER STATUS ANALYSIS

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY order_status;


-- QUERY 10: CITY-WISE REVENUE

SELECT
    c.city,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY total_revenue DESC;


-- QUERY 11: AVERAGE ORDER VALUE

SELECT
    ROUND(AVG(order_total), 2) AS average_order_value
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_id
) AS order_summary;


-- QUERY 12: PRODUCTS GENERATING LOW PROFIT

SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity * (oi.unit_price - p.cost_price))
    AS total_profit
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_profit ASC;


-- QUERY 13: CUSTOMER PURCHASE FREQUENCY

SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC, total_spending DESC;


-- QUERY 14: REVENUE CONTRIBUTION BY CATEGORY

SELECT
    category,
    category_revenue,
    ROUND(
        category_revenue * 100.0 /
        SUM(category_revenue) OVER (),
        2
    ) AS revenue_percentage
FROM (
    SELECT
        p.category,
        SUM(oi.quantity * oi.unit_price) AS category_revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY p.category
) AS category_summary
ORDER BY category_revenue DESC;


-- QUERY 15: FINAL BUSINESS PERFORMANCE SUMMARY

SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS unique_customers,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)
        AS total_revenue,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 2)
        AS total_profit
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered';


-- =====================================================
-- PROJECT COMPLETED
-- =====================================================
