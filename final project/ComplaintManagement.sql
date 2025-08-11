CREATE TABLE departments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);
CREATE TABLE complaints (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    department_id INT NOT NULL,
    status ENUM('Open', 'In Progress', 'Resolved', 'Closed') NOT NULL DEFAULT 'Open',
    FOREIGN KEY (department_id) REFERENCES departments(id)
);
CREATE TABLE responses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    complaint_id INT NOT NULL,
    responder_id INT NOT NULL,  -- could reference a staff table
    message TEXT NOT NULL,
    FOREIGN KEY (complaint_id) REFERENCES complaints(id)
);
INSERT INTO departments (name) VALUES
('Sanitation'),
('Road Maintenance'),
('Water Supply');

INSERT INTO complaints (title, department_id, status) VALUES
('Garbage not collected', 1, 'Open'),
('Potholes on main street', 2, 'In Progress'),
('Water leakage in Sector 5', 3, 'Resolved'),
('Overflowing drain', 1, 'Open');

INSERT INTO responses (complaint_id, responder_id, message) VALUES
(1, 101, 'Complaint received, will send cleaning crew'),
(2, 102, 'Road repair scheduled for next week'),
(3, 103, 'Leak fixed by water department');
SELECT status, COUNT(*) AS total
FROM complaints
GROUP BY status;
SELECT d.name AS department_name, COUNT(c.id) AS total_complaints
FROM departments d
LEFT JOIN complaints c ON d.id = c.department_id
GROUP BY d.name;
SELECT r.message
FROM responses r
JOIN complaints c ON r.complaint_id = c.id
WHERE c.id = 1; -- Complaint ID
SELECT d.name, COUNT(c.id) AS open_cases
FROM complaints c
JOIN departments d ON c.department_id = d.id
WHERE c.status = 'Open'
GROUP BY d.name;
