CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    product_id INT NOT NULL
);
CREATE TABLE returns (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    status ENUM('Pending', 'Approved', 'Rejected', 'Processed') NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (order_id) REFERENCES orders(id)
);
INSERT INTO orders (user_id, product_id) VALUES
(1, 101),
(2, 102),
(3, 103);

INSERT INTO returns (order_id, reason, status) VALUES
(1, 'Damaged item', 'Pending'),
(2, 'Wrong size', 'Approved');
SELECT 
    o.id AS order_id,
    o.user_id,
    o.product_id,
    r.id AS return_id,
    r.reason,
    r.status
FROM orders o
LEFT JOIN returns r ON o.id = r.order_id;
SELECT 
    status,
    COUNT(*) AS total_returns
FROM returns
GROUP BY status;
SELECT *
FROM orders
WHERE id NOT IN (SELECT order_id FROM returns);
