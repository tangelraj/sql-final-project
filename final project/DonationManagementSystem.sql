CREATE TABLE donors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE causes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL
);
CREATE TABLE donations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    donor_id INT NOT NULL,
    cause_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    donated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (donor_id) REFERENCES donors(id),
    FOREIGN KEY (cause_id) REFERENCES causes(id)
);
-- Donors
INSERT INTO donors (name) VALUES
('Alice'), ('Bob'), ('Charlie');

-- Causes
INSERT INTO causes (title) VALUES
('Clean Water Initiative'),
('Education for All'),
('Disaster Relief Fund');

-- Donations
INSERT INTO donations (donor_id, cause_id, amount, donated_at) VALUES
(1, 1, 100.00, '2025-08-01 10:00:00'),
(2, 1, 200.00, '2025-08-02 11:30:00'),
(1, 2, 150.00, '2025-08-03 09:45:00'),
(3, 3, 300.00, '2025-08-04 14:15:00'),
(2, 3, 250.00, '2025-08-05 16:20:00');
SELECT c.title, SUM(d.amount) AS total_donations
FROM donations d
JOIN causes c ON d.cause_id = c.id
GROUP BY c.id, c.title;
SELECT c.title, SUM(d.amount) AS total_donations
FROM donations d
JOIN causes c ON d.cause_id = c.id
GROUP BY c.id, c.title
ORDER BY total_donations DESC;
SELECT c.title, d.amount, d.donated_at
FROM donations d
JOIN causes c ON d.cause_id = c.id
WHERE d.donor_id = 1
ORDER BY d.donated_at DESC;
