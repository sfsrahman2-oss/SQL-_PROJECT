-- Active: 1779042789168@@127.0.0.1@3306@shop_db

--DATABASE
CREATE DATABASE SHOP_DB;
USE SHOP_DB;
--DDL
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    city VARCHAR(50) DEFAULT 'Dhaka',
    age INT CHECK(age >= 18)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    product_id INT,
    quantity INT NOT NULL,
    total_amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
--DML
INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Fashion'),
(3, 'Books'),
(4, 'Furniture'),
(5, 'Sports');
INSERT INTO users VALUES
(1, 'Arafat', 'arafat@gmail.com', '01711111111', 'Dhaka', 22),
(2, 'Anika', 'anika@gmail.com', '01722222222', 'Khulna', 23),
(3, 'Sanjana', 'sanjana@gmail.com', '01733333333', 'Dhaka', 21),
(4, 'Rahim', 'rahim@gmail.com', '01744444444', 'Sylhet', 25),
(5, 'Karim', 'karim@gmail.com', '01755555555', 'Rajshahi', 28),
(6, 'Nusrat', 'nusrat@gmail.com', '01766666666', 'Dhaka', 24),
(7, 'Hasan', 'hasan@gmail.com', '01777777777', 'Barisal', 29),
(8, 'Mim', 'mim@gmail.com', '01788888888', 'Comilla', 20),
(9, 'Rakib', 'rakib@gmail.com', '01799999999', 'Dhaka', 26),
(10, 'Tonmoy', 'tonmoy@gmail.com', '01800000000', 'Chittagong', 30);
INSERT INTO products VALUES
(1, 'Laptop', 75000, 10, 1),
(2, 'Mobile', 25000, 15, 1),
(3, 'Headphone', 2000, 30, 1),
(4, 'T-Shirt', 800, 50, 2),
(5, 'Jeans', 1500, 40, 2),
(6, 'Novel Book', 500, 60, 3),
(7, 'Programming Book', 1200, 25, 3),
(8, 'Chair', 3500, 20, 4),
(9, 'Table', 6000, 15, 4),
(10, 'Football', 1200, 35, 5),
(11, 'Cricket Bat', 2500, 18, 5),
(12, 'Monitor', 18000, 12, 1),
(13, 'Keyboard', 1500, 22, 1),
(14, 'Jacket', 2200, 17, 2),
(15, 'Bookshelf', 7000, 8, 4);
INSERT INTO orders VALUES
(1, 1, 1, 1, 75000, '2025-05-01'),
(2, 2, 4, 2, 1600, '2025-05-02'),
(3, 3, 2, 1, 25000, '2025-05-03'),
(4, 4, 6, 3, 1500, '2025-05-04'),
(5, 5, 8, 1, 3500, '2025-05-05'),
(6, 6, 10, 2, 2400, '2025-05-06'),
(7, 7, 12, 1, 18000, '2025-05-07'),
(8, 8, 5, 2, 3000, '2025-05-08'),
(9, 9, 7, 1, 1200, '2025-05-09'),
(10, 10, 15, 1, 7000, '2025-05-10'),
(11, 1, 3, 2, 4000, '2025-05-11'),
(12, 2, 11, 1, 2500, '2025-05-12'),
(13, 3, 14, 1, 2200, '2025-05-13'),
(14, 4, 9, 1, 6000, '2025-05-14'),
(15, 5, 13, 1, 1500, '2025-05-15'),
(16, 6, 2, 1, 25000, '2025-05-16'),
(17, 7, 1, 1, 75000, '2025-05-17'),
(18, 8, 4, 3, 2400, '2025-05-18'),
(19, 9, 6, 2, 1000, '2025-05-19'),
(20, 10, 10, 1, 1200, '2025-05-20');
--BASIC QUERY
USE SHOP_DB;
SELECT * FROM users
WHERE name LIKE 'A%';
SELECT * FROM products
WHERE category_id = 1;
SELECT * FROM orders
WHERE order_date BETWEEN '2025-05-01' AND '2025-05-10';
SELECT * FROM users
WHERE city IN ('Dhaka', 'Khulna');
SELECT * FROM users
WHERE city NOT IN ('Dhaka');
--AGGREGATION
USE SHOP_DB;
SELECT user_id, SUM(total_amount) AS total_sales
FROM orders
GROUP BY user_id;

SELECT order_date, COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_date;
SELECT user_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY user_id
HAVING SUM(total_amount) > 5000;
SELECT AVG(price) AS average_price
FROM products;
SELECT COUNT(*) AS total_products
FROM products;