CREATE DATABASE ecommerce_management;
USE ecommerce_management;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(100),
    registration_date DATE NOT NULL
);

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id),
    CHECK (price >= 0),
    CHECK (stock_quantity >= 0)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_order_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_item_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    CONSTRAINT fk_item_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CHECK (quantity > 0)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATE,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    CONSTRAINT fk_payment_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_payments_order ON payments(order_id);


-- 2. Sample Data
INSERT INTO customers (customer_name, email, city, registration_date)
VALUES
('Aarav Sharma', 'aarav@example.com', 'Pune', '2024-01-10'),
('Priya Patel', 'priya@example.com', 'Mumbai', '2024-02-14'),
('Rohan Mehta', 'rohan@example.com', 'Delhi', '2024-03-20'),
('Sneha Iyer', 'sneha@example.com', 'Bangalore', '2024-05-05'),
('Karan Singh', 'karan@example.com', 'Hyderabad', '2024-07-18'),
('Neha Gupta', 'neha@example.com', 'Pune', '2024-09-02');

INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home & Kitchen'),
('Sports');

INSERT INTO products (product_name, category_id, price, stock_quantity)
VALUES
('Wireless Headphones', 1, 2500.00, 50),
('Smartphone', 1, 18000.00, 20),
('Cotton T-Shirt', 2, 600.00, 100),
('Running Shoes', 2, 3200.00, 40),
('SQL Programming Book', 3, 450.00, 80),
('Python Handbook', 3, 550.00, 60),
('Coffee Maker', 4, 3500.00, 25),
('Mixer Grinder', 4, 4200.00, 15);

INSERT INTO orders (customer_id, order_date, status)
VALUES
(1, '2025-01-05', 'Delivered'),
(2, '2025-01-12', 'Delivered'),
(1, '2025-02-03', 'Delivered'),
(3, '2025-02-15', 'Shipped'),
(4, '2025-03-01', 'Delivered'),
(2, '2025-03-10', 'Cancelled'),
(5, '2025-03-18', 'Pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 2500.00),
(1, 5, 2, 450.00),
(2, 2, 1, 18000.00),
(3, 3, 3, 600.00),
(3, 6, 1, 550.00),
(4, 7, 1, 3500.00),
(4, 4, 1, 3200.00),
(5, 8, 1, 4200.00),
(5, 5, 1, 450.00),
(6, 1, 2, 2500.00),
(7, 4, 2, 3200.00);

INSERT INTO payments
(payment_id, order_id, payment_date, amount, payment_method, payment_status)
VALUES
(5001, 1, '2025-01-05', 3400.00, 'UPI', 'Successful'),
(5002, 2, '2025-01-12', 18000.00, 'Card', 'Successful'),
(5003, 3, '2025-02-03', 2350.00, 'Net Banking', 'Successful'),
(5004, 4, '2025-02-15', 6700.00, 'UPI', 'Successful'),
(5005, 5, '2025-03-01', 4650.00, 'Card', 'Pending'),
(5006, 6, '2025-03-10', 5000.00, 'Card', 'Failed'),
(5007, 7, '2025-03-18', 6400.00, 'Cash on Delivery', 'Pending');

SELECT * FROM customers;

SELECT * FROM categories;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM payments;

SELECT * FROM products WHERE price > 500;

SELECT * FROM orders WHERE status = 'Delivered';

SELECT * FROM products ORDER BY price DESC;

UPDATE products SET price = 2600.00 WHERE product_id = 1;

SELECT * FROM products WHERE product_id = 1;

UPDATE products SET price = 2500.00 WHERE product_id = 1;

INSERT INTO customers (customer_name, email, city, registration_date)
VALUES ('Test Customer', 'test.customer@example.com', 'Surat', '2025-04-01');

DELETE FROM customers
WHERE email = 'test.customer@example.com';

SELECT COUNT(*) AS total_customers FROM customers;

SELECT SUM(stock_quantity) AS total_stock FROM products;

SELECT AVG(price) AS average_price FROM products;

SELECT MIN(price) AS minimum_price, MAX(price) AS maximum_price FROM products;

SELECT category_id, COUNT(*) AS total_products FROM products GROUP BY category_id;

SELECT customer_id, COUNT(*) AS total_orders FROM orders GROUP BY customer_id HAVING COUNT(*) > 1;

SELECT orders.order_id, customers.customer_name, orders.order_date, orders.status
FROM orders INNER JOIN customers ON orders.customer_id = customers.customer_id;


-- 4. Business Reports
SELECT customers.customer_id, customers.customer_name, orders.order_id
FROM customers LEFT JOIN orders ON customers.customer_id = orders.customer_id;

SELECT product_name, price FROM products WHERE price > (SELECT AVG(price) FROM products);

SELECT customer_id, customer_name FROM customers WHERE customer_id NOT IN (SELECT customer_id FROM orders);

SELECT customers.customer_id, customers.customer_name,orders.order_id, orders.order_date, orders.status, products.product_name, order_items.quantity,
 order_items.unit_price, (order_items.quantity * order_items.unit_price) AS item_total
FROM customers INNER JOIN orders ON customers.customer_id = orders.customer_id
INNER JOIN order_items ON orders.order_id = order_items.order_id
INNER JOIN products ON order_items.product_id = products.product_id
ORDER BY customers.customer_id, orders.order_date;

SELECT products.product_name, SUM(order_items.quantity) AS total_quantity_sold, SUM(order_items.quantity * order_items.unit_price) AS total_sales
FROM products INNER JOIN order_items ON products.product_id = order_items.product_id
INNER JOIN orders ON order_items.order_id = orders.order_id
WHERE orders.status <> 'Cancelled'
GROUP BY products.product_id, products.product_name
ORDER BY total_sales DESC;


SELECT SUM(amount) AS total_revenue FROM payments WHERE payment_status = 'Successful';

SELECT categories.category_name, SUM(order_items.quantity) AS total_quantity_sold, SUM(order_items.quantity * order_items.unit_price) AS total_sales
FROM categories INNER JOIN products  ON categories.category_id = products.category_id
INNER JOIN order_items ON products.product_id = order_items.product_id
INNER JOIN orders ON order_items.order_id = orders.order_id
WHERE orders.status <> 'Cancelled'
GROUP BY categories.category_id, categories.category_name
ORDER BY total_sales DESC;

SELECT products.product_name,  SUM(order_items.quantity) AS quantity_sold FROM products
INNER JOIN order_items ON products.product_id = order_items.product_id
INNER JOIN orders ON order_items.order_id = orders.order_id
WHERE orders.status <> 'Cancelled'
GROUP BY products.product_id, products.product_name
ORDER BY quantity_sold DESC
LIMIT 5;

SELECT customers.customer_id, customers.customer_name, customers.email
FROM customers LEFT JOIN orders ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;

SELECT orders.order_id,customers.customer_name, orders.order_date, orders.status, payments.payment_date, payments.amount,
 payments.payment_method, payments.payment_status
FROM orders INNER JOIN customers ON orders.customer_id = customers.customer_id
LEFT JOIN payments ON orders.order_id = payments.order_id
ORDER BY orders.order_id;


-- 5. Transaction Demonstration
START TRANSACTION;

INSERT INTO orders (customer_id, order_date, status)
VALUES (1, CURDATE(), 'Confirmed');

COMMIT;

SELECT * FROM orders
WHERE customer_id = 1
ORDER BY order_id DESC;

START TRANSACTION;

UPDATE products
SET stock_quantity = stock_quantity - 5
WHERE product_id = 2;

SELECT product_id, stock_quantity
FROM products
WHERE product_id = 2;

ROLLBACK;

SELECT product_id, stock_quantity
FROM products
WHERE product_id = 2;