CREATE DATABASE ChicThreads;

CREATE TABLE dresses(
dress_id INT PRIMARY KEY,
dress_name VARCHAR,
sizee VARCHAR, 
colour VARCHAR,
price NUMERIC,
quantity INT 
);

SELECT * FROM dresses

INSERT INTO dresses (dress_id, dress_name, sizee, colour, price, quantity) values
(1, 'Floral Maxi Dress', 'M', 'Blue', 49000, 50),
(2, 'Stripped Midi Dress', 'S', 'Black/White', 39000, 30),
(3, 'Off-Shoulder Ruffle Dress', 'L', 'Red', 60000, 20),
(4, 'Checked Shirts', 'M', 'Red', 27500, 15);

DROP TABLE dresses

UPDATE dresses set price = price + 0.1 * price;

UPDATE dresses SET quantity = quantity -1 WHERE dress_name = 'Floral Maxi Dress';
UPDATE dresses SET quantity = quantity -1 WHERE dress_name = 'Stripped Midi Dress';

CREATE VIEW vDelete AS SELECT * FROM dresses WHERE quantity >0;
SELECT * FROM vDelete;





CREATE TABLE students(
id INT PRIMARY KEY,
name TEXT, 
age INT, 
grade TEXT
);

SELECT * FROM students

ALTER TABLE students ADD COLUMN email TEXT;

DROP TABLE students;

CREATE TABLE employees( 
emp_id INT ,
emp_name TEXT,
department TEXT, 
salary NUMERIC NOT NULL
);

ALTER TABLE employees add constraint emp_pk PRIMARY KEY (emp_id);

SELECT * FROM employees
DROP TABLE employees


CREATE TABLE departments(
dept_id INT PRIMARY KEY,
dept_name TEXT
);

SELECT * FROM departments
ALTER TABLE employees add constraint emp_dept_fk FOREIGN KEY (emp_id) REFERENCES departments (dept_id);



CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(255),
    category VARCHAR(255),
    price DECIMAL(10, 2)
);

CREATE TABLE customer_orders (
    order_id INT,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE
);

INSERT INTO products (product_id, product_name, category, price) VALUES
(1, 'Cooker', 'Electronics', 899.99),
(2, 'Power bank', 'Electronics', 499.99),
(3, 'External HDD', 'Electronics', 79.99),
(4, 'Shorts', 'Apparel', 19.99),
(5, 'Trousers', 'Apparel', 39.99),
(6, 'Boots', 'Apparel', 59.99),
(7, 'Centre table', 'Furniture', 149.99),
(8, 'Sofa', 'Furniture', 799.99);

INSERT INTO customer_orders (order_id, customer_id, product_id, quantity, order_date) VALUES
(1, 101, 1, 2, '2024-03-20'),
(2, 102, 3, 1, '2024-03-21'),
(3, 103, 5, 3, '2024-03-22'),
(4, 105, 7, 1, '2024-03-23'),
(5, 106, 4, 2, '2024-03-23'),
(6, 108, 8, 1, '2024-03-24'),
(7, 109, 8, 2, '2024-03-25'),
(8, 110, 1, 1, '2024-03-25');

SELECT p.category, SUM(p.price * co.quantity) AS total_sales
FROM products p
JOIN customer_orders co ON p.product_id = co.product_id
GROUP BY p.category;

SELECT p.product_name, SUM(co.quantity) AS total_quantity_sold
FROM products p
JOIN customer_orders co ON p.product_id = co.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

SELECT co.customer_id, SUM(p.price * co.quantity) AS total_order_amount
FROM customer_orders co
JOIN products p ON co.product_id = p.product_id
GROUP BY co.customer_id
HAVING SUM(p.price * co.quantity) > 500.00;

SELECT * 
FROM products 
WHERE product_name LIKE '%organic%';

SELECT * 
FROM products 
WHERE price < 499;