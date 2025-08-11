CREATE TABLE projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL
);
CREATE TABLE tasks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    status ENUM('Pending', 'In Progress', 'Completed') DEFAULT 'Pending',
    FOREIGN KEY (project_id) REFERENCES projects(id)
);
CREATE TABLE task_assignments (
    task_id INT NOT NULL,
    user_id INT NOT NULL,
    PRIMARY KEY (task_id, user_id),
    FOREIGN KEY (task_id) REFERENCES tasks(id),
    FOREIGN KEY (user_id) REFERENCES users(id)  -- users table from previous examples
);
-- Projects
INSERT INTO projects (name) VALUES
('Website Redesign'), ('Mobile App Development');

-- Tasks
INSERT INTO tasks (project_id, name, status) VALUES
(1, 'Design homepage', 'In Progress'),
(1, 'Implement backend API', 'Pending'),
(2, 'Create wireframes', 'Completed'),
(2, 'Setup authentication', 'Pending');

-- Task assignments
INSERT INTO task_assignments (task_id, user_id) VALUES
(1, 1), (1, 2),
(2, 2),
(3, 3),
(4, 1);
SELECT t.id AS task_id, t.name AS task_name, t.status,
       p.name AS project_name,
       GROUP_CONCAT(u.name ORDER BY u.name SEPARATOR ', ') AS assigned_users
FROM tasks t
JOIN projects p ON t.project_id = p.id
LEFT JOIN task_assignments ta ON t.id = ta.task_id
LEFT JOIN users u ON ta.user_id = u.id
GROUP BY t.id, t.name, t.status, p.name
ORDER BY p.name, t.id;
SELECT status, COUNT(*) AS task_count
FROM tasks
GROUP BY status;
SELECT p.name AS project_name, t.status, COUNT(*) AS task_count
FROM tasks t
JOIN projects p ON t.project_id = p.id
GROUP BY p.name, t.status
ORDER BY p.name, t.status;
SELECT t.id, t.name, t.status, p.name AS project_name
FROM tasks t
JOIN projects p ON t.project_id = p.id
JOIN task_assignments ta ON t.id = ta.task_id
WHERE ta.user_id = 1
ORDER BY p.name, t.id;
SELECT u.name AS user_name, COUNT(*) AS completed_tasks
FROM task_assignments ta
JOIN tasks t ON ta.task_id = t.id
JOIN users u ON ta.user_id = u.id
WHERE t.status = 'Completed'
GROUP BY u.name
ORDER BY completed_tasks DESC;
