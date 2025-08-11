CREATE TABLE freelancers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    skill VARCHAR(100) NOT NULL
);
CREATE TABLE projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    client_name VARCHAR(100) NOT NULL,
    title VARCHAR(200) NOT NULL
);
CREATE TABLE proposals (
    freelancer_id INT NOT NULL,
    project_id INT NOT NULL,
    bid_amount DECIMAL(10,2) NOT NULL,
    status ENUM('pending','accepted','rejected') DEFAULT 'pending',
    FOREIGN KEY (freelancer_id) REFERENCES freelancers(id),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);
INSERT INTO freelancers (name, skill) VALUES
('Alice', 'Web Development'),
('Bob', 'Graphic Design'),
('Charlie', 'Data Analysis');

INSERT INTO projects (client_name, title) VALUES
('Acme Corp', 'Website Redesign'),
('Beta LLC', 'Logo Creation'),
('Delta Inc', 'Sales Data Dashboard');

INSERT INTO proposals (freelancer_id, project_id, bid_amount, status) VALUES
(1, 1, 1500.00, 'accepted'),
(2, 2, 500.00, 'pending'),
(3, 3, 1200.00, 'accepted'),
(1, 3, 1100.00, 'rejected');
SELECT 
    f.name AS freelancer_name,
    p.title AS project_title,
    pr.bid_amount
FROM proposals pr
JOIN freelancers f ON pr.freelancer_id = f.id
JOIN projects p ON pr.project_id = p.id
WHERE pr.status = 'accepted';
SELECT 
    f.name AS freelancer_name,
    COUNT(*) AS projects_won
FROM proposals pr
JOIN freelancers f ON pr.freelancer_id = f.id
WHERE pr.status = 'accepted'
GROUP BY f.name
ORDER BY projects_won DESC;
SELECT 
    p.title AS project_title,
    f.name AS freelancer_name,
    pr.bid_amount,
    pr.status
FROM proposals pr
JOIN projects p ON pr.project_id = p.id
JOIN freelancers f ON pr.freelancer_id = f.id
WHERE p.id = 1; -- change to desired project_id
