CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE posts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    published_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE TABLE comments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    comment_text TEXT NOT NULL,
    commented_at DATETIME NOT NULL,
    FOREIGN KEY (post_id) REFERENCES posts(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
-- Users
INSERT INTO users (name) VALUES
('Alice'),
('Bob'),
('Charlie');

-- Posts
INSERT INTO posts (user_id, title, content, published_date) VALUES
(1, 'Intro to SQL', 'This is a beginner guide to SQL...', '2025-08-01'),
(2, 'Advanced SQL Joins', 'Deep dive into complex joins...', '2025-08-05');

-- Comments
INSERT INTO comments (post_id, user_id, comment_text, commented_at) VALUES
(1, 2, 'Great explanation, thanks!', '2025-08-02 10:15:00'),
(1, 3, 'This really helped me.', '2025-08-02 14:20:00'),
(2, 1, 'Clear and concise!', '2025-08-06 09:45:00');
SELECT p.id, p.title, p.published_date, u.name AS author,
       COUNT(c.id) AS comment_count
FROM posts p
JOIN users u ON p.user_id = u.id
LEFT JOIN comments c ON p.id = c.post_id
GROUP BY p.id, p.title, p.published_date, u.name;
SELECT c.comment_text, c.commented_at, u.name AS commenter
FROM comments c
JOIN users u ON c.user_id = u.id
WHERE c.post_id = 1
ORDER BY c.commented_at ASC;
SELECT p.title, p.published_date, p.content
FROM posts p
JOIN users u ON p.user_id = u.id
WHERE u.name = 'Alice';
SELECT title, published_date
FROM posts
WHERE published_date >= '2025-08-01'
ORDER BY published_date DESC;
