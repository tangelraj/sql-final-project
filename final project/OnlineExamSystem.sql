CREATE TABLE exams (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    FOREIGN KEY (course_id) REFERENCES courses(id) -- if courses table exists
);
CREATE TABLE questions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    exam_id INT NOT NULL,
    text TEXT NOT NULL,
    correct_option CHAR(1) NOT NULL,
    FOREIGN KEY (exam_id) REFERENCES exams(id)
);
CREATE TABLE student_answers (
    student_id INT NOT NULL,
    question_id INT NOT NULL,
    selected_option CHAR(1) NOT NULL,
    PRIMARY KEY (student_id, question_id),
    FOREIGN KEY (student_id) REFERENCES students(id),  -- if students table exists
    FOREIGN KEY (question_id) REFERENCES questions(id)
);
-- Exams
INSERT INTO exams (course_id, date) VALUES
(1, '2025-08-10');

-- Questions
INSERT INTO questions (exam_id, text, correct_option) VALUES
(1, 'What is the capital of France?', 'B'),
(1, 'Which SQL command is used to retrieve data?', 'A');

-- Student Answers
INSERT INTO student_answers (student_id, question_id, selected_option) VALUES
(1, 1, 'B'), -- correct
(1, 2, 'C'), -- incorrect
(2, 1, 'A'), -- incorrect
(2, 2, 'A'); -- correct
SELECT sa.student_id, q.text AS question, sa.selected_option, q.correct_option
FROM student_answers sa
JOIN questions q ON sa.question_id = q.id
JOIN exams e ON q.exam_id = e.id
WHERE e.id = 1;
SELECT sa.student_id,
       SUM(CASE WHEN sa.selected_option = q.correct_option THEN 1 ELSE 0 END) AS score
FROM student_answers sa
JOIN questions q ON sa.question_id = q.id
JOIN exams e ON q.exam_id = e.id
WHERE e.id = 1
GROUP BY sa.student_id;
SELECT AVG(score) AS avg_score
FROM (
    SELECT sa.student_id,
           SUM(CASE WHEN sa.selected_option = q.correct_option THEN 1 ELSE 0 END) AS score
    FROM student_answers sa
    JOIN questions q ON sa.question_id = q.id
    WHERE q.exam_id = 1
    GROUP BY sa.student_id
) AS student_scores;
