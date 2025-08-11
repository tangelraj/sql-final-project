CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL
);
CREATE TABLE reviews (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (product_id) REFERENCES products(id),
    UNIQUE KEY unique_user_product (user_id, product_id)
);
-- Users
INSERT INTO users (name) VALUES ('John Doe'), ('Jane Smith');

-- Products
INSERT INTO products (name) VALUES ('iPhone 15'), ('Nike Air Max');

-- Reviews
INSERT INTO reviews (user_id, product_id, rating, review)
VALUES
(1, 1, 5, 'Amazing phone!'),
(2, 1, 4, 'Great but expensive.'),
(1, 2, 5, 'Very comfortable shoes.');
SELECT p.id, p.name, 
       ROUND(AVG(r.rating), 2) AS avg_rating,
       COUNT(r.id) AS total_reviews
FROM products p
LEFT JOIN reviews r ON p.id = r.product_id
GROUP BY p.id, p.name;
SELECT p.id, p.name, 
       ROUND(AVG(r.rating), 2) AS avg_rating
FROM products p
JOIN reviews r ON p.id = r.product_id
GROUP BY p.id, p.name
HAVING COUNT(r.id) > 0
ORDER BY avg_rating DESC
LIMIT 5;
SELECT u.name AS user_name, r.rating, r.review, r.created_at
FROM reviews r
JOIN users u ON r.user_id = u.id
WHERE r.product_id = 1
ORDER BY r.created_at DESC;
INSERT INTO reviews (user_id, product_id, rating, review)
VALUES (1, 1, 4, 'Second review attempt'); -- ❌ Will fail
