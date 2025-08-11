CREATE TABLE assets (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL
);
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE assignments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    asset_id INT NOT NULL,
    user_id INT NOT NULL,
    assigned_date DATE NOT NULL,
    returned_date DATE DEFAULT NULL,
    FOREIGN KEY (asset_id) REFERENCES assets(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
-- Assets
INSERT INTO assets (name, category) VALUES
('Laptop Dell XPS', 'Laptop'),
('Projector Epson', 'Projector'),
('Office Chair A1', 'Furniture');

-- Users
INSERT INTO users (name) VALUES
('Alice'), ('Bob'), ('Charlie');

-- Assignments
INSERT INTO assignments (asset_id, user_id, assigned_date, returned_date) VALUES
(1, 1, '2025-01-10', NULL),              -- Alice currently has Laptop
(2, 2, '2025-01-05', '2025-01-20'),      -- Bob had Projector, returned
(3, 3, '2025-01-15', NULL);              -- Charlie has Office Chair
SELECT a.name AS asset_name, u.name AS assigned_to, asg.assigned_date
FROM assignments asg
JOIN assets a ON asg.asset_id = a.id
JOIN users u ON asg.user_id = u.id
WHERE asg.returned_date IS NULL;
SELECT a.name AS asset_name, u.name AS user_name, asg.assigned_date, asg.returned_date
FROM assignments asg
JOIN assets a ON asg.asset_id = a.id
JOIN users u ON asg.user_id = u.id
WHERE a.id = 1
ORDER BY asg.assigned_date DESC;
SELECT a.id, a.name, a.category
FROM assets a
WHERE a.id NOT IN (
    SELECT asset_id FROM assignments WHERE returned_date IS NULL
);
SELECT u.name AS user_name, a.name AS asset_name, asg.assigned_date, asg.returned_date
FROM assignments asg
JOIN assets a ON asg.asset_id = a.id
JOIN users u ON asg.user_id = u.id
ORDER BY u.name, asg.assigned_date DESC;
