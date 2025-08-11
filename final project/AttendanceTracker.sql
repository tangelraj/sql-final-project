CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE attendance (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late') NOT NULL,
    PRIMARY KEY (student_id, course_id, date),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
-- Students
INSERT INTO students (name) VALUES
('Alice'), ('Bob'), ('Charlie');

-- Courses
INSERT INTO courses (name) VALUES
('Math'), ('Science');

-- Attendance
INSERT INTO attendance (student_id, course_id, date, status) VALUES
(1, 1, '2025-08-01', 'Present'),
(2, 1, '2025-08-01', 'Absent'),
(3, 1, '2025-08-01', 'Late'),
(1, 2, '2025-08-01', 'Present'),
(2, 2, '2025-08-01', 'Present');
SELECT s.name, a.course_id,
       SUM(a.status = 'Present') AS present_days,
       SUM(a.status = 'Absent') AS absent_days,
       SUM(a.status = 'Late') AS late_days
FROM attendance a
JOIN students s ON a.student_id = s.id
WHERE a.course_id = 1
GROUP BY s.name, a.course_id;
SELECT s.name, c.name AS course, a.status
FROM attendance a
JOIN students s ON a.student_id = s.id
JOIN courses c ON a.course_id = c.id
WHERE a.date = '2025-08-01';
SELECT s.name,
       ROUND(100.0 * SUM(a.status = 'Present') / COUNT(*), 2) AS attendance_percentage
FROM attendance a
JOIN students s ON a.student_id = s.id
GROUP BY s.name;
