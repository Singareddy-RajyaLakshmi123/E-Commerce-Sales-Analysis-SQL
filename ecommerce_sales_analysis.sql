-- E-Commerce Sales & Customer Analytics Using SQL
-- Database: MySQL 8.0
-- Portfolio project

CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;

-- 1. TABLES
DROP VIEW IF EXISTS order_details_view;
DROP TABLE IF EXISTS Order_Items;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 2. SAMPLE DATA
INSERT INTO Customers VALUES
(1,'Aarav Sharma','aarav@example.com','Hyderabad','2025-01-10'),
(2,'Diya Reddy','diya@example.com','Vijayawada','2025-01-15'),
(3,'Kabir Rao','kabir@example.com','Bengaluru','2025-02-01'),
(4,'Ananya Kumar','ananya@example.com','Chennai','2025-02-12'),
(5,'Ishaan Gupta','ishaan@example.com','Hyderabad','2025-03-05'),
(6,'Meera Nair','meera@example.com','Pune','2025-03-15'),
(7,'Vihaan Patel','vihaan@example.com','Mumbai','2025-04-02'),
(8,'Sana Ali','sana@example.com','Delhi','2025-04-20'),
(9,'Rohan Das','rohan@example.com','Kolkata','2025-05-10'),
(10,'Tara Joshi','tara@example.com','Vijayawada','2025-05-22');

INSERT INTO Products VALUES
(101,'Laptop','Electronics',55000.00),
(102,'Smartphone','Electronics',25000.00),
(103,'Headphones','Electronics',2000.00),
(104,'Office Chair','Furniture',8000.00),
(105,'Desk','Furniture',12000.00),
(106,'Running Shoes','Fashion',3500.00),
(107,'Backpack','Fashion',1500.00),
(108,'Smart Watch','Electronics',7000.00),
(109,'Water Bottle','Lifestyle',500.00),
(110,'Keyboard','Electronics',1800.00);

INSERT INTO Orders VALUES
(1001,1,'2025-06-01','Delivered'),
(1002,2,'2025-06-02','Delivered'),
(1003,3,'2025-06-05','Delivered'),
(1004,1,'2025-06-10','Delivered'),
(1005,4,'2025-06-12','Cancelled'),
(1006,5,'2025-06-15','Delivered'),
(1007,6,'2025-07-01','Delivered'),
(1008,7,'2025-07-03','Delivered'),
(1009,2,'2025-07-08','Delivered'),
(1010,8,'2025-07-12','Pending'),
(1011,9,'2025-07-15','Delivered'),
(1012,10,'2025-07-18','Delivered'),
(1013,3,'2025-08-01','Delivered'),
(1014,5,'2025-08-04','Delivered'),
(1015,1,'2025-08-08','Delivered'),
(1016,6,'2025-08-12','Cancelled'),
(1017,7,'2025-08-15','Delivered'),
(1018,8,'2025-08-18','Delivered'),
(1019,2,'2025-08-20','Delivered'),
(1020,10,'2025-08-25','Delivered');

INSERT INTO Order_Items VALUES
(1,1001,101,1),(2,1001,103,2),
(3,1002,102,1),(4,1002,107,1),
(5,1003,106,2),(6,1003,109,2),
(7,1004,108,1),(8,1004,110,2),
(9,1005,104,1),
(10,1006,105,1),(11,1006,103,1),
(12,1007,102,1),(13,1007,109,3),
(14,1008,106,1),(15,1008,107,2),
(16,1009,101,1),
(17,1010,103,1),(18,1010,110,1),
(19,1011,104,1),(20,1011,109,2),
(21,1012,108,2),
(22,1013,102,1),(23,1013,103,1),
(24,1014,105,1),(25,1014,107,1),
(26,1015,101,1),(27,1015,110,1),
(28,1016,106,1),
(29,1017,104,2),
(30,1018,109,4),(31,1018,107,1),
(32,1019,108,1),(33,1019,103,2),
(34,1020,105,1),(35,1020,106,1);

-- 3. BUSINESS ANALYSIS QUERIES

-- Q1. Display all customers
SELECT * FROM Customers;

-- Q2. Display products priced above 5,000
SELECT product_name, category, price
FROM Products
WHERE price > 5000
ORDER BY price DESC;

-- Q3. Count total customers
SELECT COUNT(*) AS total_customers
FROM Customers;

-- Q4. Count orders by status
SELECT status, COUNT(*) AS order_count
FROM Orders
GROUP BY status
ORDER BY order_count DESC;

-- Q5. Calculate revenue from delivered orders only
SELECT SUM(oi.quantity * p.price) AS total_revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';

-- Q6. Revenue by product category (delivered orders)
SELECT p.category, SUM(oi.quantity * p.price) AS category_revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;

-- Q7. Top 5 products by revenue
SELECT p.product_name, SUM(oi.quantity * p.price) AS product_revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY product_revenue DESC
LIMIT 5;

-- Q8. Best-selling products by units sold
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;

-- Q9. Customer-wise revenue
SELECT c.customer_id, c.customer_name,
       SUM(oi.quantity * p.price) AS customer_revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY customer_revenue DESC;

-- Q10. Customers who have never placed an order
SELECT c.customer_id, c.customer_name
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Q11. Customers with total delivered revenue above 20,000
SELECT c.customer_id, c.customer_name,
       SUM(oi.quantity * p.price) AS customer_revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.quantity * p.price) > 20000;

-- Q12. Average order value (delivered orders)
SELECT AVG(order_total) AS average_order_value
FROM (
    SELECT o.order_id, SUM(oi.quantity * p.price) AS order_total
    FROM Orders o
    JOIN Order_Items oi ON o.order_id = oi.order_id
    JOIN Products p ON oi.product_id = p.product_id
    WHERE o.status = 'Delivered'
    GROUP BY o.order_id
) AS order_totals;

-- Q13. Orders with totals greater than average delivered order value (nested query)
SELECT order_id, order_total
FROM (
    SELECT o.order_id, SUM(oi.quantity * p.price) AS order_total
    FROM Orders o
    JOIN Order_Items oi ON o.order_id = oi.order_id
    JOIN Products p ON oi.product_id = p.product_id
    WHERE o.status = 'Delivered'
    GROUP BY o.order_id
) AS order_totals
WHERE order_total > (
    SELECT AVG(order_total)
    FROM (
        SELECT o2.order_id, SUM(oi2.quantity * p2.price) AS order_total
        FROM Orders o2
        JOIN Order_Items oi2 ON o2.order_id = oi2.order_id
        JOIN Products p2 ON oi2.product_id = p2.product_id
        WHERE o2.status = 'Delivered'
        GROUP BY o2.order_id
    ) AS avg_totals
);

-- Q14. Monthly revenue
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       SUM(oi.quantity * p.price) AS monthly_revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- Q15. Revenue by city
SELECT c.city, SUM(oi.quantity * p.price) AS city_revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.city
ORDER BY city_revenue DESC;

-- Q16. Rank products by revenue (window function)
SELECT product_name, product_revenue,
       DENSE_RANK() OVER (ORDER BY product_revenue DESC) AS revenue_rank
FROM (
    SELECT p.product_name,
           SUM(oi.quantity * p.price) AS product_revenue
    FROM Orders o
    JOIN Order_Items oi ON o.order_id = oi.order_id
    JOIN Products p ON oi.product_id = p.product_id
    WHERE o.status = 'Delivered'
    GROUP BY p.product_id, p.product_name
) AS product_sales;

-- Q17. Customer order frequency
SELECT c.customer_id, c.customer_name,
       COUNT(o.order_id) AS delivered_order_count
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
                  AND o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY delivered_order_count DESC;

-- Q18. Revenue per month with previous month revenue (LAG)
SELECT sales_month, monthly_revenue,
       LAG(monthly_revenue) OVER (ORDER BY sales_month) AS previous_month_revenue
FROM (
    SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
           SUM(oi.quantity * p.price) AS monthly_revenue
    FROM Orders o
    JOIN Order_Items oi ON o.order_id = oi.order_id
    JOIN Products p ON oi.product_id = p.product_id
    WHERE o.status = 'Delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
) AS monthly_sales;

-- Q19. Create a view for delivered order details
CREATE VIEW order_details_view AS
SELECT o.order_id, o.order_date, c.customer_name, c.city,
       p.product_name, p.category, p.price, oi.quantity,
       oi.quantity * p.price AS line_revenue
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';

-- Q20. Use the view
SELECT * FROM order_details_view;

-- Q21. CTE: customer revenue, filter customers with revenue above 30,000
WITH customer_sales AS (
    SELECT c.customer_id, c.customer_name,
           SUM(oi.quantity * p.price) AS revenue
    FROM Customers c
    JOIN Orders o ON c.customer_id = o.customer_id
    JOIN Order_Items oi ON o.order_id = oi.order_id
    JOIN Products p ON oi.product_id = p.product_id
    WHERE o.status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_sales
WHERE revenue > 30000
ORDER BY revenue DESC;

-- Q22. Percentage of delivered orders vs all orders
SELECT
    ROUND(100.0 * SUM(status = 'Delivered') / COUNT(*), 2) AS delivered_order_percentage
FROM Orders;

-- Q23. Products never purchased in delivered orders
SELECT p.product_id, p.product_name
FROM Products p
LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
LEFT JOIN Orders o ON oi.order_id = o.order_id AND o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
HAVING COUNT(o.order_id) = 0;

-- Q24. Quarterly revenue
SELECT CONCAT(YEAR(o.order_date), '-Q', QUARTER(o.order_date)) AS sales_quarter,
       SUM(oi.quantity * p.price) AS quarterly_revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY YEAR(o.order_date), QUARTER(o.order_date)
ORDER BY YEAR(o.order_date), QUARTER(o.order_date);

-- Q25. Customer segmentation based on delivered revenue
WITH customer_revenue AS (
    SELECT c.customer_id, c.customer_name,
           COALESCE(SUM(oi.quantity * p.price), 0) AS revenue
    FROM Customers c
    LEFT JOIN Orders o ON c.customer_id = o.customer_id
                      AND o.status = 'Delivered'
    LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
    LEFT JOIN Products p ON oi.product_id = p.product_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT customer_id, customer_name, revenue,
       CASE
           WHEN revenue >= 50000 THEN 'High Value'
           WHEN revenue >= 20000 THEN 'Medium Value'
           ELSE 'Low Value'
       END AS customer_segment
FROM customer_revenue
ORDER BY revenue DESC;
