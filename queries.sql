-- ================================================================
-- 📘 SQL REFERENCE CHEAT SHEET
-- General practice database for learning SQL queries
-- Covers CREATE, INSERT, SELECT, JOIN, GROUP BY, UPDATE, DELETE, VIEW, SUBQUERY, etc.
-- ================================================================

-- 🏗️ Step 1: Create Database
CREATE DATABASE IF NOT EXISTS SQLPracticeDB;
USE SQLPracticeDB;

-- ================================================================
-- 🧱 Step 2: Create Tables
-- ================================================================

-- 👤 Users table: stores basic user info
CREATE TABLE Users (
  user_id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) NOT NULL,
  email VARCHAR(100),
  country VARCHAR(50),
  age INT
);

-- 📦 Products table: stores items available for sale
CREATE TABLE Products (
  product_id INT PRIMARY KEY AUTO_INCREMENT,
  product_name VARCHAR(100),
  category VARCHAR(50),
  price DECIMAL(10,2)
);

-- 🛒 Orders table: records purchases made by users
CREATE TABLE Orders (
  order_id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  order_date DATE,
  total_amount DECIMAL(10,2),
  FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- 📃 OrderDetails table: links orders and products (many-to-many relationship)
CREATE TABLE OrderDetails (
  detail_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  product_id INT,
  quantity INT,
  FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 💰 Payments table: tracks payment details
CREATE TABLE Payments (
  payment_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  payment_method VARCHAR(50),
  amount_paid DECIMAL(10,2),
  payment_date DATE,
  FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- ================================================================
-- 🌱 Step 3: Insert Sample Data
-- ================================================================

INSERT INTO Users (username, email, country, age) VALUES
('alice', 'alice@example.com', 'Kenya', 25),
('brian', 'brian@example.com', 'USA', 30),
('cynthia', 'cynthia@example.com', 'Canada', 28),
('daniel', 'daniel@example.com', 'Kenya', 35);

INSERT INTO Products (product_name, category, price) VALUES
('Laptop', 'Electronics', 850.00),
('Phone', 'Electronics', 600.00),
('Desk Chair', 'Furniture', 120.00),
('Notebook', 'Stationery', 3.50),
('Pen', 'Stationery', 1.00);

INSERT INTO Orders (user_id, order_date, total_amount) VALUES
(1, '2025-10-01', 853.50),
(2, '2025-10-05', 600.00),
(3, '2025-10-10', 124.50),
(4, '2025-10-15', 1.00);

INSERT INTO OrderDetails (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 4, 1),
(2, 2, 1),
(3, 3, 1),
(3, 5, 3),
(4, 5, 1);

INSERT INTO Payments (order_id, payment_method, amount_paid, payment_date) VALUES
(1, 'Credit Card', 853.50, '2025-10-01'),
(2, 'PayPal', 600.00, '2025-10-05'),
(3, 'M-Pesa', 124.50, '2025-10-10'),
(4, 'Cash', 1.00, '2025-10-15');

-- ================================================================
-- 🔍 Step 4: Common SQL Queries
-- ================================================================

-- 1️⃣ View all users
SELECT * FROM Users;

-- 2️⃣ Select specific columns
SELECT username, country FROM Users;

-- 3️⃣ Filtering with WHERE
SELECT * FROM Products WHERE price > 100;

-- 4️⃣ Sorting with ORDER BY
SELECT * FROM Products ORDER BY price DESC;

-- 5️⃣ Using LIKE for pattern matching
SELECT * FROM Users WHERE email LIKE '%@example.com';

-- 6️⃣ Using BETWEEN
SELECT * FROM Products WHERE price BETWEEN 50 AND 700;

-- 7️⃣ Combining conditions with AND / OR
SELECT * FROM Users WHERE country = 'Kenya' AND age > 20;

-- 8️⃣ Aggregate functions
SELECT AVG(price) AS avg_price, MAX(price) AS max_price FROM Products;

-- 9️⃣ GROUP BY example: count users per country
SELECT country, COUNT(*) AS total_users FROM Users GROUP BY country;

-- 🔟 HAVING clause (used after GROUP BY)
SELECT country, COUNT(*) AS total_users
FROM Users
GROUP BY country
HAVING COUNT(*) > 1;

-- 11️⃣ INNER JOIN: users and their orders
SELECT u.username, o.order_id, o.total_amount
FROM Users u
JOIN Orders o ON u.user_id = o.user_id;

-- 12️⃣ LEFT JOIN: show all users even if they have no orders
SELECT u.username, o.order_id
FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id;

-- 13️⃣ Multi-table JOIN
SELECT u.username, p.product_name, od.quantity, o.order_date
FROM OrderDetails od
JOIN Orders o ON od.order_id = o.order_id
JOIN Users u ON o.user_id = u.user_id
JOIN Products p ON od.product_id = p.product_id;

-- 14️⃣ Subquery: find users who bought products costing more than 500
SELECT username FROM Users 
WHERE user_id IN (
  SELECT o.user_id FROM Orders o
  JOIN OrderDetails od ON o.order_id = od.order_id
  JOIN Products p ON od.product_id = p.product_id
  WHERE p.price > 500
);

-- 15️⃣ Update a user’s email
UPDATE Users SET email = 'alice_new@example.com' WHERE username = 'alice';

-- 16️⃣ Delete a product
DELETE FROM Products WHERE product_name = 'Pen';

-- 17️⃣ Create a view for all payment info
CREATE VIEW PaymentSummary AS
SELECT 
  u.username,
  o.order_id,
  pmt.payment_method,
  pmt.amount_paid,
  pmt.payment_date
FROM Payments pmt
JOIN Orders o ON pmt.order_id = o.order_id
JOIN Users u ON o.user_id = u.user_id;

-- 18️⃣ Query the view
SELECT * FROM PaymentSummary;

-- 19️⃣ Alter a table: add a phone number column to Users
ALTER TABLE Users ADD COLUMN phone_number VARCHAR(15);

-- 20️⃣ Drop a view
DROP VIEW IF EXISTS PaymentSummary;

