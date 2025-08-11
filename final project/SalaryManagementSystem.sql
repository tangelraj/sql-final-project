CREATE TABLE employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE salaries (
    emp_id INT NOT NULL,
    month DATE NOT NULL, -- Store as first day of month
    base DECIMAL(12, 2) NOT NULL,
    bonus DECIMAL(12, 2) DEFAULT 0,
    PRIMARY KEY (emp_id, month),
    FOREIGN KEY (emp_id) REFERENCES employees(id)
);
CREATE TABLE deductions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT NOT NULL,
    month DATE NOT NULL,
    reason VARCHAR(255),
    amount DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (emp_id) REFERENCES employees(id)
);
-- Employees
INSERT INTO employees (name) VALUES
('Alice'),
('Bob'),
('Charlie');

-- Salaries
INSERT INTO salaries (emp_id, month, base, bonus) VALUES
(1, '2025-08-01', 3000.00, 200.00),
(2, '2025-08-01', 3500.00, 0.00),
(3, '2025-08-01', 2800.00, 300.00);

-- Deductions
INSERT INTO deductions (emp_id, month, reason, amount) VALUES
(1, '2025-08-01', 'Late arrivals', 100.00),
(1, '2025-08-01', 'Tax', 300.00),
(2, '2025-08-01', 'Tax', 350.00);
SELECT e.name,
       s.month,
       s.base,
       s.bonus,
       IFNULL(SUM(d.amount), 0) AS total_deductions,
       (s.base + s.bonus - IFNULL(SUM(d.amount), 0)) AS final_salary
FROM employees e
JOIN salaries s ON e.id = s.emp_id
LEFT JOIN deductions d ON s.emp_id = d.emp_id AND s.month = d.month
GROUP BY e.name, s.month, s.base, s.bonus;
SELECT e.name,
       s.month,
       s.base,
       s.bonus,
       CASE WHEN s.base > 3000 THEN s.base * 0.10 ELSE 0 END AS conditional_bonus,
       (s.base + s.bonus + 
        CASE WHEN s.base > 3000 THEN s.base * 0.10 ELSE 0 END 
        - IFNULL(SUM(d.amount), 0)) AS final_salary
FROM employees e
JOIN salaries s ON e.id = s.emp_id
LEFT JOIN deductions d ON s.emp_id = d.emp_id AND s.month = d.month
GROUP BY e.name, s.month, s.base, s.bonus;
SELECT s.month,
       SUM(s.base) AS total_base,
       SUM(s.bonus) AS total_bonus,
       SUM(IFNULL(d.amount, 0)) AS total_deductions,
       SUM(s.base + s.bonus - IFNULL(d.amount, 0)) AS total_payout
FROM salaries s
LEFT JOIN deductions d ON s.emp_id = d.emp_id AND s.month = d.month
GROUP BY s.month;
