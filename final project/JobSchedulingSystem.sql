CREATE TABLE jobs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
     -- e.g., '1 DAY', '2 HOUR'
);
CREATE TABLE job_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    job_id INT NOT NULL,
    run_time DATETIME NOT NULL,
    status ENUM('SUCCESS','FAILED','RUNNING') NOT NULL,
    FOREIGN KEY (job_id) REFERENCES jobs(id)
);
INSERT INTO jobs (name, frequency) VALUES
('Data Backup', '1 DAY'),
('Email Notifications', '2 HOUR'),
('Report Generation', '12 HOUR');

INSERT INTO job_logs (job_id, run_time, status) VALUES
(1, '2025-08-10 02:00:00', 'SUCCESS'),
(1, '2025-08-11 02:00:00', 'SUCCESS'),
(1, '2025-08-11 02:00:00', 'SUCCESS'),
(2, '2025-08-11 08:00:00', 'FAILED'),
(2, '2025-08-11 10:00:00', 'SUCCESS'),
(3, '2025-08-10 12:00:00', 'SUCCESS');
SELECT 
    j.id,
    j.name,
    MAX(l.run_time) AS last_run,
    DATE_ADD(MAX(l.run_time), INTERVAL SUBSTRING_INDEX(j.frequency, ' ', 1) 
              + 0 
              SECOND) AS next_run
FROM jobs j
LEFT JOIN job_logs l ON j.id = l.job_id
GROUP BY j.id, j.name, j.frequency;
SELECT 
    j.name,
    SUM(CASE WHEN l.status = 'SUCCESS' THEN 1 ELSE 0 END) AS success_count,
    SUM(CASE WHEN l.status = 'FAILED' THEN 1 ELSE 0 END) AS failed_count,
    SUM(CASE WHEN l.status = 'RUNNING' THEN 1 ELSE 0 END) AS running_count
FROM jobs j
LEFT JOIN job_logs l ON j.id = l.job_id
GROUP BY j.name;
SELECT jl.*
FROM job_logs jl
JOIN (
    SELECT job_id, MAX(run_time) AS last_run
    FROM job_logs
    GROUP BY job_id
) latest ON jl.job_id = latest.job_id AND jl.run_time = latest.last_run;
