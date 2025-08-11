CREATE TABLE employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE leave_types (
    id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(50) NOT NULL
);
CREATE TABLE leave_requests (
    id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT NOT NULL,
    leave_type_id INT NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NOT NULL,
    status ENUM('Pending', 'Approved', 'Rejected') DEFAULT 'Pending',
    FOREIGN KEY (emp_id) REFERENCES employees(id),
    FOREIGN KEY (leave_type_id) REFERENCES leave_types(id),
    CHECK (from_date <= to_date)
);
-- Employees
INSERT INTO employees (name) VALUES
('Alice Johnson'), ('Bob Smith'), ('Charlie Brown');

-- Leave Types
INSERT INTO leave_types (type_name) VALUES
('Annual Leave'), ('Sick Leave'), ('Unpaid Leave');

-- Leave Requests
INSERT INTO leave_requests (emp_id, leave_type_id, from_date, to_date, status)
VALUES
(1, 1, '2025-08-10', '2025-08-12', 'Approved'),
(2, 2, '2025-08-11', '2025-08-11', 'Pending');
DELIMITER $$

CREATE TRIGGER prevent_overlapping_leave
BEFORE INSERT ON leave_requests
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM leave_requests
        WHERE emp_id = NEW.emp_id
          AND status IN ('Pending', 'Approved')
          AND NEW.from_date <= to_date
          AND NEW.to_date >= from_date
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Overlapping leave request for this employee';
    END IF;
END $$

DELIMITER ;
SELECT e.name AS employee_name, lt.type_name,
       SUM(DATEDIFF(lr.to_date, lr.from_date) + 1) AS total_days
FROM leave_requests lr
JOIN employees e ON lr.emp_id = e.id
JOIN leave_types lt ON lr.leave_type_id = lt.id
WHERE lr.status = 'Approved'
GROUP BY e.name, lt.type_name;
SELECT lr.id, e.name AS employee_name, lt.type_name, 
       lr.from_date, lr.to_date, lr.status
FROM leave_requests lr
JOIN employees e ON lr.emp_id = e.id
JOIN leave_types lt ON lr.leave_type_id = lt.id
WHERE lr.status = 'Pending'
ORDER BY lr.from_date;
SELECT e.name, lt.type_name, lr.from_date, lr.to_date, lr.status
FROM leave_requests lr
JOIN employees e ON lr.emp_id = e.id
JOIN leave_types lt ON lr.leave_type_id = lt.id
WHERE MONTH(lr.from_date) = 8 AND YEAR(lr.from_date) = 2025
ORDER BY lr.from_date;
SELECT e.name,
       20 - IFNULL(SUM(CASE WHEN lt.type_name = 'Annual Leave' 
                            THEN DATEDIFF(lr.to_date, lr.from_date) + 1 
                            ELSE 0 END), 0) AS remaining_annual_leave
FROM employees e
LEFT JOIN leave_requests lr 
       ON e.id = lr.emp_id AND lr.status = 'Approved'
LEFT JOIN leave_types lt ON lr.leave_type_id = lt.id
GROUP BY e.id, e.name;
