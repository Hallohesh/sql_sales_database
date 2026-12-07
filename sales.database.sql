-- Sales database for an online skincare seller (practice project)
-- Tables: customers, products, orders (orders links customers to products)
-- Written for MySQL. Run the whole file from top to bottom.
-- WARNING: this script drops and recreates its tables, so only run it on a practice database.

-- CREATE DATABASE projectsdb;
USE projectsdb;

DROP VIEW IF EXISTS sales_summary;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50)
);
INSERT INTO customers (first_name, last_name)
VALUES ('GIFT', 'AGU'),
       ('DYLAN', 'MOORE'),
       ('ZIRA', 'EZE'),
       ('GOZIE', 'ONOH'),
       ('AMANDA', 'ORJI');
SELECT * FROM customers;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);
INSERT INTO products  (name, price)
VALUES ('CeraVe hydrating facial cleanser', 21000),
       ('Pixi glow tonic', 18381),
       ('Cetaphil moisturizing cream', 18500),
       ('Ezanic azelaic acid gel', 6800),
       ('Hatomugi sunscreen', 12000);
SELECT * FROM products;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT, 
    customer_id INT NOT NULL, 
    product_id INT NOT NULL, 
    quantity INT NOT NULL, 
    order_date DATE, 
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id), 
    FOREIGN KEY (product_id) REFERENCES products(product_id));
INSERT INTO orders (customer_id, product_id, quantity, order_date)
VALUES (3, 5, 2, '2026-11-29'),
       (1, 1, 1, '2026-11-30'),
       (4, 2, 5, '2026-12-01'),
       (1, 3, 2, '2026-12-01'),
       (2, 5, 1, '2026-12-02'),
       (5, 1, 1, '2026-12-02'),
       (3, 3, 4, '2026-12-03'),
       (2, 2, 1, '2026-12-03'),
       (5, 3, 2, '2026-12-05'),
       (1, 5, 6, '2026-12-06');
SELECT * FROM orders;

-- orders per customer
SELECT customers.customer_id, customers.first_name, customers.last_name, COUNT(orders.order_id) AS orders_per_customer
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.first_name, customers.last_name;

-- total sales per product
SELECT products.product_id,
       products.name,
       SUM(orders.quantity * products.price) AS total_sales
FROM products
INNER JOIN orders
ON products.product_id = orders.product_id
GROUP BY products.product_id, products.name;

-- never ordered products
SELECT products.name
FROM products
LEFT JOIN orders
ON products.product_id = orders.product_id
WHERE orders.order_id IS NULL;

-- top customer by spend
SELECT customers.customer_id, customers.first_name, customers.last_name,
       SUM(orders.quantity * products.price) AS total_spend
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
INNER JOIN products
ON orders.product_id = products.product_id
GROUP BY customers.customer_id, customers.first_name, customers.last_name
ORDER BY total_spend DESC
LIMIT 1;

-- view summarizing sales
CREATE VIEW sales_summary AS
SELECT products.product_id, name, SUM(orders.quantity * products.price) AS total_sales
FROM products 
INNER JOIN orders
ON products.product_id = orders.product_id
GROUP BY products.product_id, products.name;
SELECT * FROM sales_summary;

SELECT
    (SELECT COUNT(*) FROM customers) AS customers,
    (SELECT COUNT(*) FROM products) AS products,
    (SELECT COUNT(*) FROM orders) AS orders;
