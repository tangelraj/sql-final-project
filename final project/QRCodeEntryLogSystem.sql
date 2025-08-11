CREATE TABLE locations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);
CREATE TABLE entry_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    location_id INT NOT NULL,
    entry_time DATETIME NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (location_id) REFERENCES locations(id)
);
INSERT INTO locations (name) VALUES
('Main Office'),
('Warehouse'),
('Conference Hall');

INSERT INTO users (name) VALUES
('Alice Smith'),
('Bob Johnson'),
('Charlie Kim');

INSERT INTO entry_logs (user_id, location_id, entry_time) VALUES
(1, 1, '2025-08-11 08:45:00'),
(2, 1, '2025-08-11 08:50:00'),
(3, 2, '2025-08-11 09:10:00'),
(1, 3, '2025-08-11 10:15:00');
SELECT 
    l.name AS location_name,
    COUNT(e.id) AS total_entries
FROM locations l
LEFT JOIN entry_logs e ON l.id = e.location_id
GROUP BY l.id, l.name
ORDER BY total_entries DESC;
SELECT 
    u.name AS user_name,
    l.name AS location_name,
    e.entry_time
FROM entry_logs e
JOIN users u ON e.user_id = u.id
JOIN locations l ON e.location_id = l.id
WHERE DATE(e.entry_time) = '2025-08-11'
ORDER BY e.entry_time ASC;
SELECT 
    u.name AS user_name,
    l.name AS location_name,
    e.entry_time
FROM entry_logs e
JOIN users u ON e.user_id = u.id
JOIN locations l ON e.location_id = l.id
WHERE e.entry_time BETWEEN '2025-08-11 08:00:00' AND '2025-08-11 09:00:00'
ORDER BY e.entry_time ASC;
