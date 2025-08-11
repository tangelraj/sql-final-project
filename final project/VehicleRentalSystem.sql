CREATE TABLE vehicles (
    id INT PRIMARY KEY AUTO_INCREMENT,
    type VARCHAR(50) NOT NULL,      -- e.g., 'Car', 'Bike', 'Van'
    plate_number VARCHAR(20) UNIQUE NOT NULL
);
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE rentals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    vehicle_id INT NOT NULL,
    customer_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    daily_rate DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(id),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
INSERT INTO vehicles (type, plate_number) VALUES
('Car', 'ABC-123'),
('Bike', 'XYZ-789'),
('Van', 'LMN-456');

INSERT INTO customers (name) VALUES
('Alice'),
('Bob'),
('Charlie');

INSERT INTO rentals (vehicle_id, customer_id, start_date, end_date, daily_rate) VALUES
(1, 1, '2025-08-01', '2025-08-05', 50.00),
(2, 2, '2025-08-03', '2025-08-04', 20.00);
SELECT 
    r.id AS rental_id,
    c.name AS customer_name,
    v.plate_number,
    DATEDIFF(r.end_date, r.start_date) + 1 AS rental_days,
    r.daily_rate,
    (DATEDIFF(r.end_date, r.start_date) + 1) * r.daily_rate AS total_charge
FROM rentals r
JOIN customers c ON r.customer_id = c.id
JOIN vehicles v ON r.vehicle_id = v.id;
SELECT *
FROM vehicles v
WHERE v.id NOT IN (
    SELECT vehicle_id
    FROM rentals
    WHERE start_date <= '2025-08-04'
      AND end_date >= '2025-08-02'
);
SELECT 
    v.plate_number,
    c.name,
    r.start_date,
    r.end_date
FROM rentals r
JOIN vehicles v ON r.vehicle_id = v.id
JOIN customers c ON r.customer_id = c.id
WHERE CURDATE() BETWEEN r.start_date AND r.end_date;
