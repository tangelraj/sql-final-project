CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);
CREATE TABLE subscriptions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    plan_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    renewal_cycle ENUM('MONTHLY', 'QUARTERLY', 'YEARLY') NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
INSERT INTO users (name) VALUES
('Alice'),
('Bob'),
('Charlie');

INSERT INTO subscriptions (user_id, plan_name, start_date, renewal_cycle) VALUES
(1, 'Basic', '2025-01-15', 'MONTHLY'),
(2, 'Premium', '2024-12-01', 'YEARLY'),
(3, 'Standard', '2025-04-10', 'QUARTERLY');
SELECT
    s.id,
    u.name,
    s.plan_name,
    s.start_date,
    s.renewal_cycle,
    CASE s.renewal_cycle
        WHEN 'MONTHLY' THEN DATE_ADD(s.start_date, INTERVAL TIMESTAMPDIFF(MONTH, s.start_date, CURDATE()) + 1 MONTH)
        WHEN 'QUARTERLY' THEN DATE_ADD(s.start_date, INTERVAL (TIMESTAMPDIFF(MONTH, s.start_date, CURDATE()) DIV 3 + 1) * 3 MONTH)
        WHEN 'YEARLY' THEN DATE_ADD(s.start_date, INTERVAL TIMESTAMPDIFF(YEAR, s.start_date, CURDATE()) + 1 YEAR)
    END AS next_renewal_date
FROM subscriptions s
JOIN users u ON s.user_id = u.id;
WITH subscription_renewals AS (
    SELECT
        s.id,
        u.name,
        s.plan_name,
        s.start_date,
        s.renewal_cycle,
        CASE s.renewal_cycle
            WHEN 'MONTHLY' THEN DATE_ADD(s.start_date, INTERVAL TIMESTAMPDIFF(MONTH, s.start_date, CURDATE()) + 1 MONTH)
            WHEN 'QUARTERLY' THEN DATE_ADD(s.start_date, INTERVAL (TIMESTAMPDIFF(MONTH, s.start_date, CURDATE()) DIV 3 + 1) * 3 MONTH)
            WHEN 'YEARLY' THEN DATE_ADD(s.start_date, INTERVAL TIMESTAMPDIFF(YEAR, s.start_date, CURDATE()) + 1 YEAR)
        END AS next_renewal_date
    FROM subscriptions s
    JOIN users u ON s.user_id = u.id
)
SELECT *
FROM subscription_renewals
WHERE next_renewal_date < CURDATE();
WITH subscription_renewals AS (
    SELECT
        s.id,
        u.name,
        s.plan_name,
        s.start_date,
        s.renewal_cycle,
        CASE s.renewal_cycle
            WHEN 'MONTHLY' THEN DATE_ADD(s.start_date, INTERVAL TIMESTAMPDIFF(MONTH, s.start_date, CURDATE()) + 1 MONTH)
            WHEN 'QUARTERLY' THEN DATE_ADD(s.start_date, INTERVAL (TIMESTAMPDIFF(MONTH, s.start_date, CURDATE()) DIV 3 + 1) * 3 MONTH)
            WHEN 'YEARLY' THEN DATE_ADD(s.start_date, INTERVAL TIMESTAMPDIFF(YEAR, s.start_date, CURDATE()) + 1 YEAR)
        END AS next_renewal_date
    FROM subscriptions s
    JOIN users u ON s.user_id = u.id
)
SELECT *
FROM subscription_renewals
WHERE next_renewal_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);
