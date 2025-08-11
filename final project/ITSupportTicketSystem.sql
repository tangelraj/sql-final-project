CREATE TABLE tickets (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    issue VARCHAR(500) NOT NULL,
    category VARCHAR(100) NOT NULL,
    status ENUM('Open', 'In Progress', 'Resolved', 'Closed') NOT NULL,
    created_at DATETIME NOT NULL,
    resolved_at DATETIME NULL
);
CREATE TABLE support_staff (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);
CREATE TABLE assignments (
    ticket_id INT NOT NULL,
    staff_id INT NOT NULL,
    PRIMARY KEY (ticket_id, staff_id),
    FOREIGN KEY (ticket_id) REFERENCES tickets(id),
    FOREIGN KEY (staff_id) REFERENCES support_staff(id)
);
INSERT INTO tickets (user_id, issue, category, status, created_at, resolved_at) VALUES
(101, 'Cannot log in to account', 'Login', 'Resolved', '2025-08-01 09:00:00', '2025-08-01 11:30:00'),
(102, 'Email not syncing', 'Email', 'Closed', '2025-08-02 10:15:00', '2025-08-02 13:45:00'),
(103, 'Computer running slow', 'Hardware', 'Open', '2025-08-05 14:20:00', NULL);

INSERT INTO support_staff (name) VALUES
('Alice Johnson'),
('Bob Smith');

INSERT INTO assignments (ticket_id, staff_id) VALUES
(1, 1),
(2, 2),
(3, 1);
SELECT 
    category,
    ROUND(AVG(TIMESTAMPDIFF(MINUTE, created_at, resolved_at)) / 60, 2) AS avg_resolution_hours
FROM tickets
WHERE resolved_at IS NOT NULL
GROUP BY category;
SELECT 
    category,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY category
ORDER BY total_tickets DESC;
SELECT 
    s.name AS staff_name,
    COUNT(a.ticket_id) AS tickets_assigned
FROM support_staff s
LEFT JOIN assignments a ON s.id = a.staff_id
GROUP BY s.id, s.name
ORDER BY tickets_assigned DESC;
