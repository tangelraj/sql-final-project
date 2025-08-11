CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE leads (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    source VARCHAR(100) NOT NULL
);
CREATE TABLE deals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    lead_id INT NOT NULL,
    user_id INT NOT NULL,
    stage ENUM('Prospect', 'Negotiation', 'Closed Won', 'Closed Lost') NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
    created_at DATE NOT NULL,
    FOREIGN KEY (lead_id) REFERENCES leads(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
-- Users
INSERT INTO users (name) VALUES
('Alice Johnson'), ('Bob Smith'), ('Charlie Brown');

-- Leads
INSERT INTO leads (name, source) VALUES
('Acme Corp', 'Website'),
('Beta Ltd', 'Referral'),
('Gamma Inc', 'Cold Call');

-- Deals
INSERT INTO deals (lead_id, user_id, stage, amount, created_at) VALUES
(1, 1, 'Prospect', 5000, '2025-07-15'),
(1, 1, 'Negotiation', 5000, '2025-07-20'),
(1, 1, 'Closed Won', 5000, '2025-07-25'),
(2, 2, 'Prospect', 3000, '2025-07-18'),
(2, 2, 'Closed Lost', 3000, '2025-07-21'),
(3, 3, 'Prospect', 8000, '2025-07-19');
SELECT d.id, l.name AS lead_name, u.name AS owner, 
       d.stage, d.amount, d.created_at
FROM deals d
JOIN leads l ON d.lead_id = l.id
JOIN users u ON d.user_id = u.id
WHERE d.stage = 'Negotiation'
ORDER BY d.created_at DESC;
SELECT d.id, l.name AS lead_name, u.name AS owner, d.stage, d.amount
FROM deals d
JOIN leads l ON d.lead_id = l.id
JOIN users u ON d.user_id = u.id
WHERE d.created_at BETWEEN '2025-07-15' AND '2025-07-25';
SELECT l.name AS lead_name,
       d.stage,
       d.amount,
       d.created_at,
       ROW_NUMBER() OVER (PARTITION BY d.lead_id ORDER BY d.created_at) AS stage_order
FROM deals d
JOIN leads l ON d.lead_id = l.id
ORDER BY l.name, stage_order;
WITH latest_stage AS (
    SELECT d.lead_id, d.stage, d.amount, d.created_at,
           ROW_NUMBER() OVER (PARTITION BY d.lead_id ORDER BY d.created_at DESC) AS rn
    FROM deals d
)
SELECT l.name AS lead_name, u.name AS owner, ls.stage, ls.amount, ls.created_at
FROM latest_stage ls
JOIN leads l ON ls.lead_id = l.id
JOIN deals d ON ls.lead_id = d.lead_id AND ls.created_at = d.created_at
JOIN users u ON d.user_id = u.id
WHERE ls.rn = 1;
SELECT u.name AS owner, SUM(d.amount) AS total_closed_value
FROM deals d
JOIN users u ON d.user_id = u.id
WHERE d.stage = 'Closed Won'
GROUP BY u.name
ORDER BY total_closed_value DESC;
