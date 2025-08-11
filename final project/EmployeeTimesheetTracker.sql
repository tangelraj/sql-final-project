CREATE TABLE employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dept VARCHAR(100) NOT NULL
);
CREATE TABLE projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL
);
CREATE TABLE timesheets (
    id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT NOT NULL,
    project_id INT NOT NULL,
    hours DECIMAL(5,2) NOT NULL CHECK (hours > 0),
    date DATE NOT NULL,
    FOREIGN KEY (emp_id) REFERENCES employees(id),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);
-- Employees
INSERT INTO employees (name, dept) VALUES
('Alice Johnson', 'Engineering'),
('Bob Smith', 'Design'),
('Charlie Brown', 'Engineering');

-- Projects
INSERT INTO projects (name) VALUES
('E-Commerce Website'),
('Mobile App'),
('Data Migration');

-- Timesheets
INSERT INTO timesheets (emp_id, project_id, hours, date) VALUES
(1, 1, 8, '2025-08-04'),
(1, 1, 7.5, '2025-08-05'),
(1, 2, 6, '2025-08-06'),
(2, 1, 5, '2025-08-04'),
(2, 3, 7, '2025-08-05'),
(3, 2, 8, '2025-08-04');
SELECT t.id, e.name AS employee_name, p.name AS project_name, 
       t.hours, t.date
FROM timesheets t
JOIN employees e ON t.emp_id = e.id
JOIN projects p ON t.project_id = p.id
WHERE p.id = 1  -- E-Commerce Website
ORDER BY t.date;
SELECT e.name AS employee_name, p.name AS project_name,
       SUM(t.hours) AS total_hours
FROM timesheets t
JOIN employees e ON t.emp_id = e.id
JOIN projects p ON t.project_id = p.id
GROUP BY e.name, p.name
ORDER BY e.name, p.name;
SELECT e.name AS employee_name, SUM(t.hours) AS weekly_hours
FROM timesheets t
JOIN employees e ON t.emp_id = e.id
WHERE YEARWEEK(t.date, 1) = YEARWEEK(CURDATE(), 1)
GROUP BY e.name;
SELECT e.name AS employee_name, SUM(t.hours) AS monthly_hours
FROM timesheets t
JOIN employees e ON t.emp_id = e.id
WHERE YEAR(t.date) = YEAR(CURDATE())
  AND MONTH(t.date) = MONTH(CURDATE())
GROUP BY e.name;
SELECT p.name AS project_name, t.hours, t.date
FROM timesheets t
JOIN projects p ON t.project_id = p.id
WHERE t.emp_id = 1
ORDER BY t.date DESC;
