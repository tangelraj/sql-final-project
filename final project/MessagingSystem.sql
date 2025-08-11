CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE conversations (
    id INT PRIMARY KEY AUTO_INCREMENT
);
CREATE TABLE messages (
    id INT PRIMARY KEY AUTO_INCREMENT,
    conversation_id INT NOT NULL,
    sender_id INT NOT NULL,
    message_text TEXT NOT NULL,
    sent_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (conversation_id) REFERENCES conversations(id),
    FOREIGN KEY (sender_id) REFERENCES users(id)
);
-- Users
INSERT INTO users (name) VALUES
('Alice'), ('Bob'), ('Charlie');

-- Conversations
INSERT INTO conversations VALUES (1), (2);

-- Messages
INSERT INTO messages (conversation_id, sender_id, message_text) VALUES
(1, 1, 'Hey Bob!'),
(1, 2, 'Hi Alice! How are you?'),
(1, 1, 'I’m good, thanks for asking!'),
(2, 2, 'Hey Charlie, are you free later?'),
(2, 3, 'Yes, what’s up?');
SELECT m1.conversation_id, m1.message_text, m1.sent_at
FROM messages m1
JOIN (
    SELECT conversation_id, MAX(sent_at) AS latest_time
    FROM messages
    GROUP BY conversation_id
) m2 
ON m1.conversation_id = m2.conversation_id 
AND m1.sent_at = m2.latest_time;
SELECT u.name AS sender, m.message_text, m.sent_at
FROM messages m
JOIN users u ON m.sender_id = u.id
WHERE m.conversation_id = 1
ORDER BY m.sent_at;
SELECT c.id AS conversation_id, u.name AS last_sender, m.message_text, m.sent_at
FROM conversations c
JOIN messages m ON c.id = m.conversation_id
JOIN users u ON m.sender_id = u.id
WHERE c.id IN (
    SELECT conversation_id 
    FROM messages 
    WHERE sender_id = 1 OR conversation_id IN (
        SELECT conversation_id
        FROM messages
        WHERE sender_id <> 1
    )
)
AND m.sent_at = (
    SELECT MAX(sent_at) 
    FROM messages 
    WHERE conversation_id = c.id
);
