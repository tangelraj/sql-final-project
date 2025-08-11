CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL
);
CREATE TABLE feedback (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    user_id INT NOT NULL,
    rating DECIMAL(2,1) CHECK (rating >= 1 AND rating <= 5),
    comments TEXT,
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
INSERT INTO courses (title) VALUES
('SQL Fundamentals'),
('Advanced Python'),
('Data Analysis with Excel');

INSERT INTO feedback (course_id, user_id, rating, comments) VALUES
(1, 101, 5.0, 'Excellent and very detailed!'),
(1, 102, 4.0, 'Good course, learned a lot.'),
(2, 103, 3.5, 'Some topics were rushed.'),
(3, 104, 4.5, 'Great practical examples!');
SELECT 
    c.title,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM courses c
LEFT JOIN feedback f ON c.id = f.course_id
GROUP BY c.id, c.title;
SELECT 
    c.title,
    SUM(CASE WHEN f.rating >= 4 THEN 1 ELSE 0 END) AS positive_count,
    SUM(CASE WHEN f.rating = 3 THEN 1 ELSE 0 END) AS neutral_count,
    SUM(CASE WHEN f.rating < 3 THEN 1 ELSE 0 END) AS negative_count
FROM courses c
LEFT JOIN feedback f ON c.id = f.course_id
GROUP BY c.id, c.title;
SELECT 
    c.title,
    f.user_id,
    f.rating,
    f.comments
FROM feedback f
JOIN courses c ON f.course_id = c.id
WHERE c.id = 1;
