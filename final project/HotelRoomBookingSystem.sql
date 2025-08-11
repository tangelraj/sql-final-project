CREATE TABLE rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    number VARCHAR(10) NOT NULL UNIQUE,
    type VARCHAR(50) NOT NULL
);
CREATE TABLE guests (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT NOT NULL,
    guest_id INT NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NOT NULL,
    FOREIGN KEY (room_id) REFERENCES rooms(id),
    FOREIGN KEY (guest_id) REFERENCES guests(id),
    CHECK (from_date < to_date)
);
-- Rooms
INSERT INTO rooms (number, type) VALUES
('101', 'Single'),
('102', 'Double'),
('201', 'Suite');

-- Guests
INSERT INTO guests (name) VALUES
('Alice Johnson'),
('Bob Smith'),
('Charlie Brown');

-- Bookings
INSERT INTO bookings (room_id, guest_id, from_date, to_date) VALUES
(1, 1, '2025-08-10', '2025-08-12'),
(2, 2, '2025-08-11', '2025-08-15');
SELECT b1.id AS booking_id_1, b2.id AS booking_id_2, b1.room_id
FROM bookings b1
JOIN bookings b2 
    ON b1.room_id = b2.room_id
    AND b1.id < b2.id
    AND b1.from_date < b2.to_date
    AND b2.from_date < b1.to_date;
SELECT r.id, r.number, r.type
FROM rooms r
WHERE r.id NOT IN (
    SELECT b.room_id
    FROM bookings b
    WHERE b.from_date < '2025-08-14'
      AND b.to_date > '2025-08-12'
);
SELECT b.id, r.number AS room_number, r.type, g.name AS guest_name, b.from_date, b.to_date
FROM bookings b
JOIN rooms r ON b.room_id = r.id
JOIN guests g ON b.guest_id = g.id
ORDER BY b.from_date;
