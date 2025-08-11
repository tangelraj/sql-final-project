CREATE TABLE events (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    max_capacity INT NOT NULL CHECK (max_capacity > 0)
);
CREATE TABLE attendees (
    event_id INT NOT NULL,
    user_id INT NOT NULL,
    registered_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (event_id, user_id),
    FOREIGN KEY (event_id) REFERENCES events(id)
    -- Assume user_id references users table if exists
);
INSERT INTO events (title, max_capacity) VALUES
('Tech Conference 2025', 100),
('Art Workshop', 30),
('Music Festival', 500);

INSERT INTO attendees (event_id, user_id, registered_at) VALUES
(1, 101, '2025-07-01 10:00:00'),
(1, 102, '2025-07-02 12:00:00'),
(2, 201, '2025-07-05 09:30:00'),
(1, 103, '2025-07-06 14:00:00'),
(3, 301, '2025-07-03 18:00:00');
SELECT 
    e.title,
    COUNT(a.user_id) AS participant_count,
    e.max_capacity
FROM events e
LEFT JOIN attendees a ON e.id = a.event_id
GROUP BY e.id, e.title, e.max_capacity;
SELECT 
    e.title,
    COUNT(a.user_id) AS participant_count,
    e.max_capacity,
    ROUND(COUNT(a.user_id) / e.max_capacity * 100, 2) AS percent_filled
FROM events e
LEFT JOIN attendees a ON e.id = a.event_id
GROUP BY e.id, e.title, e.max_capacity
HAVING percent_filled >= 90;
SELECT user_id, registered_at
FROM attendees
WHERE event_id = 1;
