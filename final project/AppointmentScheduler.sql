CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE services (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE appointments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    service_id INT NOT NULL,
    appointment_time DATETIME NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (service_id) REFERENCES services(id)
);
INSERT INTO users (name) VALUES
('Alice Johnson'), ('Bob Smith'), ('Charlie Brown');

INSERT INTO services (name) VALUES
('Haircut'), ('Massage'), ('Consultation');

INSERT INTO appointments (user_id, service_id, appointment_time) VALUES
(1, 1, '2025-08-15 10:00:00'),
(2, 2, '2025-08-15 11:00:00');
DELIMITER $$

CREATE TRIGGER prevent_time_clash
BEFORE INSERT ON appointments
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM appointments
        WHERE appointment_time = NEW.appointment_time
          AND service_id = NEW.service_id
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Time slot already booked for this service';
    END IF;
END $$

DELIMITER ;
SELECT a.id, u.name AS user_name, s.name AS service_name, a.appointment_time
FROM appointments a
JOIN users u ON a.user_id = u.id
JOIN services s ON a.service_id = s.id
WHERE DATE(a.appointment_time) = '2025-08-15'
ORDER BY a.appointment_time;
SELECT a.id, u.name AS user_name, a.appointment_time
FROM appointments a
JOIN users u ON a.user_id = u.id
WHERE a.service_id = 1
ORDER BY a.appointment_time;
SELECT a.id, u.name AS user_name, s.name AS service_name, a.appointment_time
FROM appointments a
JOIN users u ON a.user_id = u.id
JOIN services s ON a.service_id = s.id
WHERE a.appointment_time > NOW()
ORDER BY a.appointment_time ASC;
SELECT s.name AS service_name, DATE(a.appointment_time) AS date, COUNT(*) AS total_bookings
FROM appointments a
JOIN services s ON a.service_id = s.id
GROUP BY s.name, DATE(a.appointment_time)
ORDER BY date, total_bookings DESC;
