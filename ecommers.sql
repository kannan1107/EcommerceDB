-- create the DB

create database ecommerce;

-- create the customer table





SHOW DATABASES;

-- Open the DB

USE ecommerce;

-- Create the customer table

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    address VARCHAR(250),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

USE ecommerce;



select * from customers;

-- remove the table
DROP TABLE customers;


CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
	name VARCHAR(50),
    email VARCHAR(100),
    addess VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);





-- Create the Order Table

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    `order` VARCHAR(100),
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- show the all tables list
show tables;

-- create the product table

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    description TEXT,
    price DECIMAL(10, 2),
    stock INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- insert customer table data

INSERT INTO customers (name, email, addess) VALUES
('Alice Johnson', 'alice@example.com', '123 Main St'),
('Bob Smith', 'bob@example.com', '456 Elm St'),
('Carol White', 'carol@example.com', '789 Oak St');

-- show the customers table


select * from customers;


-- insert products table data

INSERT INTO products (name, price, description) VALUES
('Product A', 50.00, 'Description for Product A'),
('Product B', 30.00, 'Description for Product B'),
('Product C', 60.00, 'Description for Product C'),
('Product D', 200.00, 'High-end product D'),
('Product E', 150.00, 'Premium product E');


-- show the products table

select * from products;


-- insert the orders bale data

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, NOW() - INTERVAL 5 DAY, 100.00),
(2, NOW() - INTERVAL 35 DAY, 200.00),
(3, NOW() - INTERVAL 10 DAY, 250.00),
(1, NOW() - INTERVAL 2 DAY, 180.00);


show tables;


-- Retrieve all customers who have placed an order in the last 30 days

select * from customers join orders on customers.customer_id = orders.customer_id where
orders.order_date >= current_date() - interval 30 day;


-- Get the total amount of all orders placed by each customer.



SELECT customers.name, SUM(orders.total_amount) AS total_spent
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id;



select * from products;



-- Add a new column discount to the products table.


ALTER TABLE products
ADD discount DECIMAL(5, 2) DEFAULT 0.00;

-- Retrieve the top 3 products with the highest price.

SELECT * FROM products
ORDER BY price DESC
LIMIT 3;

-- Join the orders and customers tables to retrieve the customer's 
-- name and order date for each order. 

SELECT customers.name AS name, orders.order_date
FROM orders 
JOIN customers  ON orders.customer_id = customers.customer_id;


select * from orders;

select * from products;

-- Retrieve the orders with a total amount greater than 150.00.

SELECT * FROM orders
WHERE total_amount > 150.00;

-- Normalize the database by creating a separate table for order 
-- items and updating the orders table to reference the order_items table.

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);



USE ecommerce;

select * from products;

select * from orders;


INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1), -- Alice ordered 1x Product A
(2, 2, 2), -- Bob ordered 2x Product B
(3, 3, 2), -- Carol ordered 2x Product C
(4, 1, 2), -- Alice ordered 2x Product A
(4, 4, 1); -- Alice also ordered 1x Product D


select * from order_items;



ALTER TABLE products
CHANGE COLUMN name product_name VARCHAR(255);

-- Retrieve the average total of all orders.

SELECT AVG(total_amount) AS average_order_total
FROM orders;

ALTER TABLE customers
CHANGE COLUMN addess address VARCHAR(255);


select * from customers;
select * from products;

-- Get the names of customers who have ordered Product A.

SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE p.product_name = 'Product A';  


use ecommerce;

SET SQL_SAFE_UPDATES = 0;

UPDATE products
SET price = 45
WHERE product_name = 'Product C' AND price = 60;
