CREATE TABLE tables (
    id INT PRIMARY KEY AUTO_INCREMENT,
    table_number INT NOT NULL,
    capacity INT NOT NULL
);
CREATE TABLE guests (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE reservations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    guest_id INT NOT NULL,
    table_id INT NOT NULL,
    date DATE NOT NULL,
    time_slot VARCHAR(20) NOT NULL, -- e.g., '18:00-20:00'
    FOREIGN KEY (guest_id) REFERENCES guests(id),
    FOREIGN KEY (table_id) REFERENCES tables(id)
);
INSERT INTO tables (table_number, capacity) VALUES
(1, 2),
(2, 4),
(3, 6);

INSERT INTO guests (name) VALUES
('Alice'),
('Bob'),
('Charlie');

INSERT INTO reservations (guest_id, table_id, date, time_slot) VALUES
(1, 1, '2025-08-11', '18:00-20:00'),
(2, 2, '2025-08-11', '19:00-21:00'),
(3, 1, '2025-08-11', '20:00-22:00');
SELECT 
    r1.id AS res1_id,
    r2.id AS res2_id,
    t.table_number
FROM reservations r1
JOIN reservations r2 
    ON r1.table_id = r2.table_id
    AND r1.id < r2.id
    AND r1.date = r2.date
    AND r1.start_time < r2.end_time
    AND r1.end_time > r2.start_time
JOIN tables t ON r1.table_id = t.id;
SELECT 
    date,
    COUNT(*) AS total_reservations,
    SUM(t.capacity) AS total_seated_capacity
FROM reservations r
JOIN tables t ON r.table_id = t.id
GROUP BY date
ORDER BY date;
SELECT *
FROM tables t
WHERE t.id NOT IN (
    SELECT table_id
    FROM reservations
    WHERE date = '2025-08-11'
      AND (
          start_time < '19:00:00'
          AND end_time > '18:00:00'
      )
);
