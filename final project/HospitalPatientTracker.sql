CREATE TABLE patients (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL
);
CREATE TABLE doctors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL
);
CREATE TABLE visits (
    id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_time DATETIME NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES patients(id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(id),
    CONSTRAINT unique_doctor_time UNIQUE (doctor_id, visit_time)
);
-- Patients
INSERT INTO patients (name, dob) VALUES
('John Doe', '1985-04-10'),
('Jane Smith', '1990-09-22');

-- Doctors
INSERT INTO doctors (name, specialization) VALUES
('Dr. Alice Brown', 'Cardiology'),
('Dr. David Green', 'Pediatrics');

-- Visits
INSERT INTO visits (patient_id, doctor_id, visit_time) VALUES
(1, 1, '2025-08-12 09:00:00'),
(2, 2, '2025-08-12 10:30:00');
SELECT p.name AS patient_name, v.visit_time
FROM visits v
JOIN patients p ON v.patient_id = p.id
WHERE v.doctor_id = 1
  AND DATE(v.visit_time) = '2025-08-12'
ORDER BY v.visit_time;
SELECT d.name AS doctor_name, d.specialization, v.visit_time
FROM visits v
JOIN doctors d ON v.doctor_id = d.id
WHERE v.patient_id = 1
ORDER BY v.visit_time DESC;
DELIMITER //
CREATE TRIGGER prevent_overlap
BEFORE INSERT ON visits
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM visits
        WHERE doctor_id = NEW.doctor_id
          AND ABS(TIMESTAMPDIFF(MINUTE, visit_time, NEW.visit_time)) < 30
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Doctor already has an appointment in this time slot';
    END IF;
END;
//
DELIMITER ;
SELECT d.name, COUNT(v.id) AS total_visits
FROM doctors d
LEFT JOIN visits v ON d.id = v.doctor_id
GROUP BY d.id, d.name
ORDER BY total_visits DESC;
