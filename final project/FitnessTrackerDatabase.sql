CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE workouts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    type VARCHAR(50) NOT NULL
);
CREATE TABLE workout_logs (
    user_id INT NOT NULL,
    workout_id INT NOT NULL,
    duration INT NOT NULL, -- duration in minutes
    log_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (workout_id) REFERENCES workouts(id)
);
INSERT INTO users (name) VALUES
('Alice'),
('Bob'),
('Charlie');

INSERT INTO workouts (name, type) VALUES
('Running', 'Cardio'),
('Cycling', 'Cardio'),
('Weight Lifting', 'Strength');

INSERT INTO workout_logs (user_id, workout_id, duration, log_date) VALUES
(1, 1, 30, '2025-08-04'),
(1, 3, 45, '2025-08-05'),
(2, 2, 40, '2025-08-06'),
(3, 1, 25, '2025-08-07'),
(1, 2, 50, '2025-08-08'),
(2, 3, 60, '2025-08-08');
SELECT 
    u.name AS user_name,
    YEARWEEK(wl.log_date, 1) AS year_week,
    SUM(wl.duration) AS total_minutes
FROM workout_logs wl
JOIN users u ON wl.user_id = u.id
GROUP BY u.name, YEARWEEK(wl.log_date, 1)
ORDER BY u.name, year_week;
SELECT 
    u.name AS user_name,
    w.name AS workout_name,
    w.type AS workout_type,
    wl.duration,
    wl.log_date
FROM workout_logs wl
JOIN users u ON wl.user_id = u.id
JOIN workouts w ON wl.workout_id = w.id
ORDER BY wl.log_date DESC;
SELECT 
    u.name AS user_name,
    YEARWEEK(wl.log_date, 1) AS year_week,
    w.type AS workout_type,
    SUM(wl.duration) AS total_minutes
FROM workout_logs wl
JOIN users u ON wl.user_id = u.id
JOIN workouts w ON wl.workout_id = w.id
GROUP BY u.name, year_week, w.type
ORDER BY u.name, year_week, workout_type;
