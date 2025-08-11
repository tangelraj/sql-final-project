CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);
CREATE TABLE batches (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0),
    expiry_date DATE NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO products (name) VALUES
('Milk'),
('Bread'),
('Eggs');

INSERT INTO batches (product_id, quantity, expiry_date) VALUES
(1, 50, '2025-08-05'),  -- expired
(1, 30, '2025-08-15'),  -- still good
(2, 20, '2025-08-01'),  -- expired
(3, 100, '2025-08-30'); -- still good
SELECT p.name AS product_name,
       b.quantity,
       b.expiry_date
FROM batches b
JOIN products p ON b.product_id = p.id
WHERE b.expiry_date < CURDATE();
SELECT p.name AS product_name,
       SUM(b.quantity) AS total_quantity
FROM batches b
JOIN products p ON b.product_id = p.id
WHERE b.expiry_date >= CURDATE()
GROUP BY p.name;
SELECT p.name AS product_name,
       b.quantity,
       b.expiry_date
FROM batches b
JOIN products p ON b.product_id = p.id
WHERE b.expiry_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);
SELECT p.name AS product_name,
       SUM(b.quantity) AS total_quantity
FROM batches b
JOIN products p ON b.product_id = p.id
GROUP BY p.name;
