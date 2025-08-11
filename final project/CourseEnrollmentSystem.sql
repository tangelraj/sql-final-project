CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    instructor VARCHAR(100) NOT NULL
);
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL
);
CREATE TABLE enrollments (
    course_id INT NOT NULL,
    student_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    PRIMARY KEY (course_id, student_id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    FOREIGN KEY (student_id) REFERENCES students(id)
);
-- Courses
INSERT INTO courses (title, instructor) VALUES
('Database Systems', 'Dr. Smith'),
('Web Development', 'Prof. Johnson'),
('Data Science', 'Dr. Lee');

-- Students
INSERT INTO students (name, email) VALUES
('Alice Johnson', 'alice@example.com'),
('Bob Smith', 'bob@example.com'),
('Charlie Brown', 'charlie@example.com');

-- Enrollments
INSERT INTO enrollments (course_id, student_id, enroll_date) VALUES
(1, 1, '2025-08-01'),
(1, 2, '2025-08-02'),
(2, 1, '2025-08-03'),
(3, 3, '2025-08-05');
SELECT s.id, s.name, s.email
FROM enrollments e
JOIN students s ON e.student_id = s.id
WHERE e.course_id = 1;
SELECT c.title, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.title
ORDER BY total_students DESC;
SELECT c.id, c.title, c.instructor, e.enroll_date
FROM enrollments e
JOIN courses c ON e.course_id = c.id
WHERE e.student_id = 1;
SELECT c.id, c.title
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
WHERE e.student_id IS NULL;
SELECT c.title, s.name, e.enroll_date
FROM enrollments e
JOIN courses c ON e.course_id = c.id
JOIN students s ON e.student_id = s.id
ORDER BY e.enroll_date DESC
LIMIT 5;
