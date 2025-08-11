CREATE TABLE clients (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE invoices (
    id INT PRIMARY KEY AUTO_INCREMENT,
    client_id INT NOT NULL,
    date DATE NOT NULL,
    FOREIGN KEY (client_id) REFERENCES clients(id)
);
CREATE TABLE invoice_items (
    invoice_id INT NOT NULL,
    description VARCHAR(255) NOT NULL,
    quantity INT NOT NULL,
    rate DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (invoice_id, description),
    FOREIGN KEY (invoice_id) REFERENCES invoices(id)
);
-- Clients
INSERT INTO clients (name) VALUES
('Acme Corp'),
('Beta Solutions');

-- Invoices
INSERT INTO invoices (client_id, date) VALUES
(1, '2025-08-01'),
(1, '2025-08-05'),
(2, '2025-08-02');

-- Invoice Items
INSERT INTO invoice_items (invoice_id, description, quantity, rate) VALUES
(1, 'Website Design', 1, 1500.00),
(1, 'Hosting (12 months)', 1, 120.00),
(2, 'SEO Optimization', 5, 200.00),
(3, 'App Development', 1, 5000.00),
(3, 'Maintenance', 6, 100.00);
SELECT i.id AS invoice_id,
       c.name AS client,
       i.date,
       ii.description,
       ii.quantity,
       ii.rate,
       (ii.quantity * ii.rate) AS line_total
FROM invoices i
JOIN clients c ON i.client_id = c.id
JOIN invoice_items ii ON i.id = ii.invoice_id
WHERE i.id = 1;
SELECT i.id AS invoice_id,
       c.name AS client,
       i.date,
       SUM(ii.quantity * ii.rate) AS subtotal
FROM invoices i
JOIN clients c ON i.client_id = c.id
JOIN invoice_items ii ON i.id = ii.invoice_id
GROUP BY i.id, c.name, i.date;
SELECT i.id, i.date, SUM(ii.quantity * ii.rate) AS total_amount
FROM invoices i
JOIN invoice_items ii ON i.id = ii.invoice_id
WHERE i.client_id = 1
GROUP BY i.id, i.date
ORDER BY i.date DESC;
