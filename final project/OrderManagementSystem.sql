CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    image_url VARCHAR(255)
);
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    status ENUM('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled') DEFAULT 'Pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id)
);
-- Users
INSERT INTO users (name, email) VALUES
('John Doe', 'john@example.com'),
('Jane Smith', 'jane@example.com');

-- Products
INSERT INTO products (name, description, price, stock, image_url) VALUES
('iPhone 15', 'Latest iPhone model', 999.99, 50, 'images/iphone15.jpg'),
('Nike Air Max', 'Comfortable running shoes', 149.99, 100, 'images/nike_airmax.jpg');

-- Orders
INSERT INTO orders (user_id, status) VALUES
(1, 'Pending'),
(2, 'Shipped');

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 999.99),  -- John's iPhone
(1, 2, 2, 149.99),  -- John's 2 Nike shoes
(2, 2, 1, 149.99);  -- Jane's 1 Nike shoes
SELECT o.id AS order_id, o.status, o.created_at,
       p.name AS product_name, oi.quantity, oi.price,
       (oi.quantity * oi.price) AS total_price
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE o.user_id = 1  -- Replace with user ID
ORDER BY o.created_at DESC;
SELECT o.id AS order_id, SUM(oi.quantity * oi.price) AS order_total
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
WHERE o.user_id = 1
GROUP BY o.id;
UPDATE orders
SET status = 'Shipped'
WHERE id = 1;
START TRANSACTION;

-- Create the order
INSERT INTO orders (user_id, status) VALUES (1, 'Pending');
SET @order_id = LAST_INSERT_ID();

-- Add order items
INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES (@order_id, 1, 1, 999.99),
       (@order_id, 2, 1, 149.99);

-- Update stock
UPDATE products SET stock = stock - 1 WHERE id = 1;
UPDATE products SET stock = stock - 1 WHERE id = 2;

COMMIT;
START TRANSACTION;

-- Restore stock
UPDATE products p
JOIN order_items oi ON p.id = oi.product_id
SET p.stock = p.stock + oi.quantity
WHERE oi.order_id = 1;

-- Change order status
UPDATE orders SET status = 'Cancelled' WHERE id = 1;

COMMIT;
