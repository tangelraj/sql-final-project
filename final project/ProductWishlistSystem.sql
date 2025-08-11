CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL
);
CREATE TABLE wishlist (
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    PRIMARY KEY (user_id, product_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
-- Users
INSERT INTO users (name) VALUES
('Alice'), ('Bob'), ('Charlie');

-- Products
INSERT INTO products (name) VALUES
('iPhone 15 Pro'), ('MacBook Air'), ('Nike Air Max');

-- Wishlist Entries
INSERT INTO wishlist (user_id, product_id) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 3),
(3, 1);
SELECT p.name
FROM wishlist w
JOIN products p ON w.product_id = p.id
WHERE w.user_id = 1;
SELECT p.name, COUNT(w.user_id) AS wish_count
FROM wishlist w
JOIN products p ON w.product_id = p.id
GROUP BY p.id, p.name
ORDER BY wish_count DESC;
SELECT u.name
FROM wishlist w
JOIN users u ON w.user_id = u.id
WHERE w.product_id = 1;
