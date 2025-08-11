CREATE TABLE jobs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    company VARCHAR(100) NOT NULL
);
CREATE TABLE candidates (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE applications (
    job_id INT NOT NULL,
    candidate_id INT NOT NULL,
    status ENUM('Applied', 'Interview', 'Offered', 'Rejected') NOT NULL,
    applied_at DATETIME NOT NULL,
    PRIMARY KEY (job_id, candidate_id),
    FOREIGN KEY (job_id) REFERENCES jobs(id),
    FOREIGN KEY (candidate_id) REFERENCES candidates(id)
);
-- Jobs
INSERT INTO jobs (title, company) VALUES
('Software Engineer', 'TechCorp'),
('Data Analyst', 'DataWorks'),
('UI/UX Designer', 'DesignHub');

-- Candidates
INSERT INTO candidates (name) VALUES
('Alice Johnson'),
('Bob Smith'),
('Charlie Brown');

-- Applications
INSERT INTO applications (job_id, candidate_id, status, applied_at) VALUES
(1, 1, 'Applied', '2025-08-01 09:15:00'),
(1, 2, 'Interview', '2025-08-02 10:30:00'),
(2, 1, 'Rejected', '2025-08-03 14:00:00'),
(3, 3, 'Offered', '2025-08-04 11:20:00');
SELECT c.name, j.title, a.status, a.applied_at
FROM applications a
JOIN candidates c ON a.candidate_id = c.id
JOIN jobs j ON a.job_id = j.id
WHERE a.status = 'Interview';
SELECT j.title, COUNT(a.candidate_id) AS applicant_count
FROM jobs j
LEFT JOIN applications a ON j.id = a.job_id
GROUP BY j.id, j.title;
SELECT c.name, COUNT(DISTINCT a.job_id) AS jobs_applied
FROM candidates c
JOIN applications a ON c.id = a.candidate_id
GROUP BY c.id, c.name
HAVING COUNT(DISTINCT a.job_id) > 1;
