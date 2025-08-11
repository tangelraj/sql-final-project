CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE notifications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    message TEXT NOT NULL,
    status ENUM('unread', 'read') DEFAULT 'unread',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
-- Users
INSERT INTO users (name) VALUES
('Alice'), ('Bob'), ('Charlie');

-- Notifications
INSERT INTO notifications (user_id, message, status, created_at) VALUES
(1, 'Your order #1234 has been shipped', 'unread', '2025-08-10 10:00:00'),
(1, 'Your password was changed successfully', 'read', '2025-08-09 09:00:00'),
(2, 'You have a new friend request', 'unread', '2025-08-11 12:15:00'),
(3, 'Weekly summary is available', 'unread', '2025-08-11 08:45:00'),
(3, 'Your subscription will expire soon', 'read', '2025-08-08 14:30:00');
SELECT user_id, COUNT(*) AS unread_count
FROM notifications
WHERE status = 'unread'
GROUP BY user_id;
SELECT message, status, created_at
FROM notifications
WHERE user_id = 1
ORDER BY created_at DESC;
UPDATE notifications
SET status = 'read'
WHERE user_id = 1 AND status = 'unread';
UPDATE notifications
SET status = 'read'
WHERE id = 1;
