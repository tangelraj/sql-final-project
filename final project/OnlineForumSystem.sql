CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE threads (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    user_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE TABLE posts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    thread_id INT NOT NULL,
    user_id INT NOT NULL,
    content TEXT NOT NULL,
    parent_post_id INT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (thread_id) REFERENCES threads(id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (parent_post_id) REFERENCES posts(id)
);
-- Users
INSERT INTO users (name) VALUES ('Alice'), ('Bob'), ('Charlie');

-- Threads
INSERT INTO threads (title, user_id) VALUES
('Best SQL Tips', 1),
('Database Indexing Strategies', 2);

-- Posts
INSERT INTO posts (thread_id, user_id, content, parent_post_id) VALUES
(1, 1, 'Here are my top SQL tips...', NULL),
(1, 2, 'Thanks for sharing, Alice!', 1),
(1, 3, 'I agree with Bob.', 2),
(2, 2, 'Indexing is crucial for performance.', NULL),
(2, 1, 'Yes, especially on large datasets.', 4);
SELECT 
    p.id AS post_id,
    p.content,
    u.name AS author,
    p.parent_post_id,
    parent.content AS parent_content
FROM posts p
JOIN users u ON p.user_id = u.id
LEFT JOIN posts parent ON p.parent_post_id = parent.id
WHERE p.thread_id = 1
ORDER BY p.posted_at;
SELECT 
    t.id,
    t.title,
    COUNT(p.id) AS total_posts
FROM threads t
LEFT JOIN posts p ON t.id = p.thread_id
GROUP BY t.id, t.title
ORDER BY total_posts DESC;
SELECT p.id, p.content, u.name AS author, p.posted_at
FROM posts p
JOIN users u ON p.user_id = u.id
WHERE p.thread_id = 1
  AND p.parent_post_id IS NULL
ORDER BY p.posted_at;
SELECT p.id, p.content, u.name AS author, p.posted_at
FROM posts p
JOIN users u ON p.user_id = u.id
WHERE p.parent_post_id = 1
ORDER BY p.posted_at;
