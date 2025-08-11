CREATE TABLE polls (
    id INT PRIMARY KEY AUTO_INCREMENT,
    question VARCHAR(255) NOT NULL
);
CREATE TABLE options (
    id INT PRIMARY KEY AUTO_INCREMENT,
    poll_id INT NOT NULL,
    option_text VARCHAR(255) NOT NULL,
    FOREIGN KEY (poll_id) REFERENCES polls(id)
);
CREATE TABLE votes (
    user_id INT NOT NULL,
    option_id INT NOT NULL,
    voted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, option_id), -- Prevent duplicate vote for same option by same user
    FOREIGN KEY (option_id) REFERENCES options(id)
);
-- Polls
INSERT INTO polls (question) VALUES
('What is your favorite programming language?');

-- Options
INSERT INTO options (poll_id, option_text) VALUES
(1, 'Python'),
(1, 'JavaScript'),
(1, 'Java'),
(1, 'C++');

-- Votes
INSERT INTO votes (user_id, option_id) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 3);
SELECT o.option_text, COUNT(v.user_id) AS total_votes
FROM options o
LEFT JOIN votes v ON o.id = v.option_id
WHERE o.poll_id = 1
GROUP BY o.option_text
ORDER BY total_votes DESC;
SELECT 
    o.option_text,
    COUNT(v.user_id) AS votes,
    ROUND(100.0 * COUNT(v.user_id) / SUM(COUNT(v.user_id)) OVER (), 2) AS percentage
FROM options o
LEFT JOIN votes v ON o.id = v.option_id
WHERE o.poll_id = 1
GROUP BY o.option_text;
ALTER TABLE votes
ADD CONSTRAINT unique_vote_per_poll
UNIQUE (user_id, option_id);
ALTER TABLE votes
ADD poll_id INT NOT NULL;
-- Then add UNIQUE(user_id, poll_id)
