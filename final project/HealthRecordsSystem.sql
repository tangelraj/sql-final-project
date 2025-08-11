CREATE TABLE patients (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL
);
CREATE TABLE prescriptions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    date DATE NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);
CREATE TABLE medications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE prescription_details (
    prescription_id INT NOT NULL,
    medication_id INT NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    PRIMARY KEY (prescription_id, medication_id),
    FOREIGN KEY (prescription_id) REFERENCES prescriptions(id),
    FOREIGN KEY (medication_id) REFERENCES medications(id)
);
-- Patients
INSERT INTO patients (name, dob) VALUES
('John Doe', '1985-04-10'),
('Jane Smith', '1990-09-22');

-- Medications
INSERT INTO medications (name) VALUES
('Amoxicillin'),
('Ibuprofen'),
('Paracetamol');

-- Prescriptions
INSERT INTO prescriptions (patient_id, date) VALUES
(1, '2025-08-01'),
(1, '2025-08-10'),
(2, '2025-08-05');

-- Prescription Details
INSERT INTO prescription_details (prescription_id, medication_id, dosage) VALUES
(1, 1, '500mg twice daily'),
(1, 2, '200mg once daily'),
(2, 3, '500mg every 6 hours'),
(3, 2, '400mg every 8 hours');
SELECT p.date, m.name AS medication, pd.dosage
FROM prescriptions p
JOIN prescription_details pd ON p.id = pd.prescription_id
JOIN medications m ON pd.medication_id = m.id
WHERE p.patient_id = 1
ORDER BY p.date DESC;
SELECT pa.name AS patient, p.date, m.name AS medication, pd.dosage
FROM prescriptions p
JOIN patients pa ON p.patient_id = pa.id
JOIN prescription_details pd ON p.id = pd.prescription_id
JOIN medications m ON pd.medication_id = m.id
WHERE p.date BETWEEN '2025-08-01' AND '2025-08-10'
ORDER BY p.date;
SELECT pa.name, COUNT(p.id) AS total_prescriptions
FROM patients pa
LEFT JOIN prescriptions p ON pa.id = p.patient_id
GROUP BY pa.id, pa.name;
