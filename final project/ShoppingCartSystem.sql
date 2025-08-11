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
CREATE TABLE carts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE TABLE cart_items (
    cart_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (cart_id, product_id),
    FOREIGN KEY (cart_id) REFERENCES carts(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id)
);
-- Users
INSERT INTO users (name, email) VALUES
('John Doe', 'john@example.com'),
('Jane Smith', 'jane@example.com');

-- Products
INSERT INTO products (name, description, price, stock, image_url) VALUES
('iPhone 15', 'Latest iPhone model', 999.99, 50, 'images/iphone15.jpg'),
('Nike Air Max', 'Comfortable running shoes', 149.99, 100, 'images/nike_airmax.jpg'),
('Samsung Smart TV', '55-inch UHD TV', 799.99, 25, 'images/samsung_tv.jpg');

-- Carts
INSERT INTO carts (user_id) VALUES (1), (2);

-- Cart Items
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES
(1, 1, 1),  -- John has 1 iPhone
(1, 2, 2),  -- John has 2 Nike shoes
(2, 3, 1);  -- Jane has 1 Samsung TV
SELECT ci.product_id, p.name, p.price, ci.quantity, 
       (p.price * ci.quantity) AS total_price
FROM cart_items ci
JOIN products p ON ci.product_id = p.id
JOIN carts c ON ci.cart_id = c.id
JOIN users u ON c.user_id = u.id
WHERE u.id = 1; -- Replace with user's ID
SELECT SUM(p.price * ci.quantity) AS total_cart_value
FROM cart_items ci
JOIN products p ON ci.product_id = p.id
JOIN carts c ON ci.cart_id = c.id
WHERE c.user_id = 1; -- Replace with user's ID
INSERT INTO cart_items (cart_id, product_id, quantity)
VALUES (1, 3, 1)  -- Add 1 Samsung TV to John's cart
ON DUPLICATE KEY UPDATE quantity = quantity + 1;
UPDATE cart_items
SET quantity = 3
WHERE cart_id = 1 AND product_id = 2;
DELETE FROM cart_items
WHERE cart_id = 1 AND product_id = 2;
