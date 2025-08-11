CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE lessons (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
CREATE TABLE progress (
    student_id INT NOT NULL,
    lesson_id INT NOT NULL,
    completed_at DATETIME,
    PRIMARY KEY (student_id, lesson_id),
    FOREIGN KEY (lesson_id) REFERENCES lessons(id)
);
-- Courses
INSERT INTO courses (name) VALUES
('SQL Basics'), ('Python Programming');

-- Lessons
INSERT INTO lessons (course_id, title) VALUES
(1, 'Introduction to SQL'),
(1, 'SELECT Queries'),
(1, 'JOIN Operations'),
(2, 'Introduction to Python'),
(2, 'Data Types'),
(2, 'Control Flow');

-- Progress
INSERT INTO progress (student_id, lesson_id, completed_at) VALUES
(101, 1, '2025-08-01 10:00:00'),
(101, 2, '2025-08-02 11:00:00'),
(101, 4, '2025-08-05 09:00:00'),
(102, 1, '2025-08-03 14:00:00'),
(102, 2, NULL),
(102, 3, NULL);
SELECT 
    p.student_id,
    l.course_id,
    CONCAT(ROUND(COUNT(p.completed_at) * 100.0 / COUNT(l.id), 2), '%') AS completion_percentage
FROM lessons l
LEFT JOIN progress p 
    ON l.id = p.lesson_id
GROUP BY p.student_id, l.course_id;
SELECT l.title, p.completed_at
FROM lessons l
JOIN progress p ON l.id = p.lesson_id
WHERE p.student_id = 101 AND l.course_id = 1 AND p.completed_at IS NOT NULL;
SELECT l.title
FROM lessons l
LEFT JOIN progress p 
    ON l.id = p.lesson_id AND p.student_id = 101
WHERE p.completed_at IS NULL;
