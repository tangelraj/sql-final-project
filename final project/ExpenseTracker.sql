CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE expenses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
-- Users
INSERT INTO users (name) VALUES
('Alice'),
('Bob');

-- Categories
INSERT INTO categories (name) VALUES
('Groceries'),
('Transport'),
('Entertainment'),
('Utilities');

-- Expenses
INSERT INTO expenses (user_id, category_id, amount, date) VALUES
(1, 1, 50.75, '2025-08-01'),
(1, 2, 15.00, '2025-08-02'),
(1, 3, 25.00, '2025-08-05'),
(2, 1, 40.50, '2025-08-03'),
(2, 4, 60.00, '2025-08-04');
SELECT c.name AS category, SUM(e.amount) AS total_spent
FROM expenses e
JOIN categories c ON e.category_id = c.id
WHERE e.user_id = 1
GROUP BY c.id, c.name
ORDER BY total_spent DESC;
SELECT u.name AS user, DATE_FORMAT(e.date, '%Y-%m') AS month, SUM(e.amount) AS total_spent
FROM expenses e
JOIN users u ON e.user_id = u.id
GROUP BY u.name, DATE_FORMAT(e.date, '%Y-%m')
ORDER BY month DESC;
SELECT u.name AS user, c.name AS category, e.amount, e.date
FROM expenses e
JOIN users u ON e.user_id = u.id
JOIN categories c ON e.category_id = c.id
WHERE e.amount BETWEEN 20 AND 50
ORDER BY e.amount DESC;
SELECT c.name AS category,
       DATE_FORMAT(e.date, '%Y-%m') AS month,
       SUM(e.amount) AS total_spent
FROM expenses e
JOIN categories c ON e.category_id = c.id
GROUP BY c.name, DATE_FORMAT(e.date, '%Y-%m')
ORDER BY month DESC, total_spent DESC;
