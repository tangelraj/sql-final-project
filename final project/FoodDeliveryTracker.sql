CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_id INT NOT NULL,
    user_id INT NOT NULL,
    placed_at DATETIME NOT NULL,
    delivered_at DATETIME NULL
);
CREATE TABLE delivery_agents (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);
CREATE TABLE deliveries (
    order_id INT PRIMARY KEY,
    agent_id INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (agent_id) REFERENCES delivery_agents(id)
);
INSERT INTO orders (restaurant_id, user_id, placed_at, delivered_at) VALUES
(1, 101, '2025-08-01 12:05:00', '2025-08-01 12:40:00'),
(2, 102, '2025-08-01 12:10:00', '2025-08-01 12:50:00'),
(1, 103, '2025-08-02 18:15:00', NULL);

INSERT INTO delivery_agents (name) VALUES
('Alex Chen'),
('Maria Lopez');

INSERT INTO deliveries (order_id, agent_id) VALUES
(1, 1),
(2, 2),
(3, 1);
SELECT 
    restaurant_id,
    ROUND(AVG(TIMESTAMPDIFF(MINUTE, placed_at, delivered_at)), 2) AS avg_delivery_minutes
FROM orders
WHERE delivered_at IS NOT NULL
GROUP BY restaurant_id;
SELECT 
    da.name AS agent_name,
    COUNT(d.order_id) AS total_deliveries
FROM delivery_agents da
LEFT JOIN deliveries d ON da.id = d.agent_id
GROUP BY da.id, da.name
ORDER BY total_deliveries DESC;
SELECT 
    da.name AS agent_name,
    MAX(TIMESTAMPDIFF(MINUTE, o.placed_at, o.delivered_at)) AS longest_delivery_minutes
FROM delivery_agents da
JOIN deliveries d ON da.id = d.agent_id
JOIN orders o ON d.order_id = o.id
WHERE o.delivered_at IS NOT NULL
GROUP BY da.id, da.name;
