CREATE TABLE accounts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    balance DECIMAL(15, 2) DEFAULT 0
);
CREATE TABLE transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    type ENUM('deposit', 'withdrawal', 'transfer') NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES accounts(id)
);
-- Accounts
INSERT INTO accounts (user_id, balance) VALUES
(1, 1000.00),
(2, 2000.00);

-- Transactions
INSERT INTO transactions (account_id, type, amount, timestamp) VALUES
(1, 'deposit', 500.00, '2025-08-01 09:00:00'),
(1, 'withdrawal', 200.00, '2025-08-02 14:30:00'),
(2, 'deposit', 300.00, '2025-08-01 10:00:00'),
(2, 'withdrawal', 150.00, '2025-08-03 12:15:00');
WITH transaction_totals AS (
    SELECT account_id,
           SUM(CASE WHEN type = 'deposit' THEN amount ELSE -amount END) AS net_change
    FROM transactions
    GROUP BY account_id
)
SELECT a.id AS account_id,
       a.user_id,
       a.balance + IFNULL(t.net_change, 0) AS current_balance
FROM accounts a
LEFT JOIN transaction_totals t ON a.id = t.account_id;
SELECT id, type, amount, timestamp
FROM transactions
WHERE account_id = 1
ORDER BY timestamp DESC;
SELECT account_id,
       SUM(CASE WHEN type = 'deposit' THEN amount ELSE 0 END) AS total_deposits,
       SUM(CASE WHEN type = 'withdrawal' THEN amount ELSE 0 END) AS total_withdrawals
FROM transactions
GROUP BY account_id;
