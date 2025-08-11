CREATE TABLE loans (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    principal DECIMAL(15, 2) NOT NULL,
    interest_rate DECIMAL(5, 2) NOT NULL, -- annual rate in %
    start_date DATE NOT NULL,
    tenure_months INT NOT NULL
);
CREATE TABLE payments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    loan_id INT NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    paid_on DATE NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES loans(id)
);
-- Loans
INSERT INTO loans (user_id, principal, interest_rate, start_date, tenure_months) VALUES
(1, 100000.00, 10.00, '2025-01-01', 12),
(2, 50000.00, 8.50, '2025-03-15', 6);

-- Payments
INSERT INTO payments (loan_id, amount, paid_on) VALUES
(1, 9000.00, '2025-02-01'),
(1, 9000.00, '2025-03-01'),
(2, 8600.00, '2025-04-01');
SELECT l.id AS loan_id,
       l.principal,
       l.interest_rate,
       (l.principal * (1 + (l.interest_rate / 100))) AS total_due,
       IFNULL(SUM(p.amount), 0) AS total_paid,
       ((l.principal * (1 + (l.interest_rate / 100))) - IFNULL(SUM(p.amount), 0)) AS balance_remaining
FROM loans l
LEFT JOIN payments p ON l.id = p.loan_id
GROUP BY l.id, l.principal, l.interest_rate;
SELECT l.id AS loan_id,
       DATE_ADD(l.start_date, INTERVAL COUNT(p.id) MONTH) AS next_due_date
FROM loans l
LEFT JOIN payments p ON l.id = p.loan_id
GROUP BY l.id, l.start_date;
SELECT l.id AS loan_id,
       u.user_id,
       DATE_ADD(l.start_date, INTERVAL COUNT(p.id) MONTH) AS expected_due,
       CURDATE() AS today
FROM loans l
LEFT JOIN payments p ON l.id = p.loan_id
JOIN users u ON u.id = l.user_id
GROUP BY l.id
HAVING expected_due < CURDATE();
