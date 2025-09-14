-- ===============================
-- 1. Create tables
-- ===============================

-- Drop tables if they already exist (for clean re-run)
DROP TABLE IF EXISTS employees, offices, products, productlines, customers, orders;

-- Create 'offices' table
CREATE TABLE offices (
    officeCode VARCHAR(10) PRIMARY KEY,
    city VARCHAR(50),
    country VARCHAR(50)
);

-- Create 'employees' table
CREATE TABLE employees (
    employeeNumber INT PRIMARY KEY,
    firstName VARCHAR(50),
    lastName VARCHAR(50),
    email VARCHAR(100),
    officeCode VARCHAR(10),
    FOREIGN KEY (officeCode) REFERENCES offices(officeCode)
);

-- Create 'productlines' table
CREATE TABLE productlines (
    productLine VARCHAR(50) PRIMARY KEY,
    textDescription TEXT
);

-- Create 'products' table
CREATE TABLE products (
    productCode VARCHAR(15) PRIMARY KEY,
    productName VARCHAR(100),
    productLine VARCHAR(50),
    productVendor VARCHAR(100),
    FOREIGN KEY (productLine) REFERENCES productlines(productLine)
);

-- Create 'customers' table
CREATE TABLE customers (
    customerNumber INT PRIMARY KEY,
    customerName VARCHAR(100),
    contactLastName VARCHAR(50),
    contactFirstName VARCHAR(50),
    phone VARCHAR(20)
);

-- Create 'orders' table
CREATE TABLE orders (
    orderNumber INT PRIMARY KEY,
    orderDate DATE,
    shippedDate DATE,
    status VARCHAR(20),
    customerNumber INT,
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);

-- ===============================
-- 2. Insert hypothetical data
-- ===============================

-- Insert data into offices
INSERT INTO offices (officeCode, city, country) VALUES
('1', 'New York', 'USA'),
('2', 'London', 'UK'),
('3', 'Tokyo', 'Japan');

-- Insert data into employees
INSERT INTO employees (employeeNumber, firstName, lastName, email, officeCode) VALUES
(101, 'Alice', 'Smith', 'alice.smith@example.com', '1'),
(102, 'Bob', 'Johnson', 'bob.johnson@example.com', '2'),
(103, 'Carol', 'Lee', 'carol.lee@example.com', '3');

-- Insert data into productlines
INSERT INTO productlines (productLine, textDescription) VALUES
('Classic Cars', 'Classic vintage cars'),
('Motorcycles', 'Two-wheeled motor vehicles');

-- Insert data into products
INSERT INTO products (productCode, productName, productLine, productVendor) VALUES
('P001', 'Harley Davidson WLA', 'Motorcycles', 'Harley Inc'),
('P002', '1957 Ford Thunderbird', 'Classic Cars', 'Ford Vintage'),
('P003', 'Yamaha XSR700', NULL, 'Yamaha Co');

-- Insert data into customers
INSERT INTO customers (customerNumber, customerName, contactLastName, contactFirstName, phone) VALUES
(201, 'John’s Auto', 'Doe', 'John', '123-456-7890'),
(202, 'Speed Motors', 'Black', 'Will', '234-567-8901'),
(203, 'Retro Wheels', 'Green', 'Lana', '345-678-9012');

-- Insert data into orders
INSERT INTO orders (orderNumber, orderDate, shippedDate, status, customerNumber) VALUES
(301, '2025-09-01', '2025-09-03', 'Shipped', 201),
(302, '2025-09-02', '2025-09-05', 'Shipped', 202),
(303, '2025-09-03', NULL, 'In Process', 203),
(304, '2025-09-04', NULL, 'Cancelled', NULL);  -- Unmatched customer

-- ===============================
-- 3. Assignment Queries
-- ===============================

-- Question 1 🧑‍💼
-- INNER JOIN employees with offices
SELECT 
    e.firstName,
    e.lastName,
    e.email,
    e.officeCode
FROM employees AS e
INNER JOIN offices AS o ON e.officeCode = o.officeCode;

-- Question 2 🛍️
-- LEFT JOIN products with productlines
SELECT 
    p.productName,
    p.productVendor,
    p.productLine
FROM products AS p
LEFT JOIN productlines AS pl ON p.productLine = pl.productLine;

-- Question 3 📦
-- RIGHT JOIN customers with orders
SELECT 
    o.orderDate,
    o.shippedDate,
    o.status,
    o.customerNumber
FROM customers AS c
RIGHT JOIN orders AS o ON c.customerNumber = o.customerNumber
ORDER BY o.orderDate
LIMIT 10;
