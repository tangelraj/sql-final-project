CREATE TABLE surveys (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL
);
CREATE TABLE questions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    survey_id INT NOT NULL,
    question_text VARCHAR(500) NOT NULL,
    FOREIGN KEY (survey_id) REFERENCES surveys(id)
);
CREATE TABLE responses (
    user_id INT NOT NULL,
    question_id INT NOT NULL,
    answer_text VARCHAR(255) NOT NULL,
    PRIMARY KEY (user_id, question_id),
    FOREIGN KEY (question_id) REFERENCES questions(id)
);
-- Surveys
INSERT INTO surveys (title) VALUES
('Customer Satisfaction Survey');

-- Questions
INSERT INTO questions (survey_id, question_text) VALUES
(1, 'How satisfied are you with our service?'),
(1, 'Would you recommend us to others?');

-- Responses
INSERT INTO responses (user_id, question_id, answer_text) VALUES
(101, 1, 'Very Satisfied'),
(101, 2, 'Yes'),
(102, 1, 'Satisfied'),
(102, 2, 'Yes'),
(103, 1, 'Dissatisfied'),
(103, 2, 'No');
SELECT 
    q.question_text,
    r.answer_text,
    COUNT(*) AS response_count
FROM responses r
JOIN questions q ON r.question_id = q.id
WHERE q.survey_id = 1
GROUP BY q.question_text, r.answer_text
ORDER BY q.question_text, response_count DESC;
SELECT
    SUM(CASE WHEN answer_text = 'Very Satisfied' THEN 1 ELSE 0 END) AS very_satisfied,
    SUM(CASE WHEN answer_text = 'Satisfied' THEN 1 ELSE 0 END) AS satisfied,
    SUM(CASE WHEN answer_text = 'Dissatisfied' THEN 1 ELSE 0 END) AS dissatisfied
FROM responses
WHERE question_id = 1;
SELECT 
    r.user_id,
    MAX(CASE WHEN q.id = 1 THEN r.answer_text END) AS q1_response,
    MAX(CASE WHEN q.id = 2 THEN r.answer_text END) AS q2_response
FROM responses r
JOIN questions q ON r.question_id = q.id
WHERE q.survey_id = 1
GROUP BY r.user_id;
