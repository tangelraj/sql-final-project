CREATE TABLE tenants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    tenant_id INT NOT NULL,
    FOREIGN KEY (tenant_id) REFERENCES tenants(id)
);
CREATE TABLE data (
    id INT PRIMARY KEY AUTO_INCREMENT,
    tenant_id INT NOT NULL,
    content TEXT NOT NULL,
    FOREIGN KEY (tenant_id) REFERENCES tenants(id)
);
INSERT INTO tenants (name) VALUES
('Tenant Alpha'),
('Tenant Beta');

INSERT INTO users (name, tenant_id) VALUES
('Alice', 1),
('Bob', 1),
('Charlie', 2);

INSERT INTO data (tenant_id, content) VALUES
(1, 'Alpha report Q1'),
(1, 'Alpha sales data'),
(2, 'Beta customer list');
SELECT d.*
FROM data d
JOIN tenants t ON d.tenant_id = t.id
WHERE t.id = 1; -- Tenant Alpha only
SELECT u.*
FROM users u
WHERE u.tenant_id = 2; -- Tenant Beta users
SELECT d.*
FROM data d
JOIN users u ON u.tenant_id = d.tenant_id
WHERE u.id = current_user_id;
SELECT t.name, COUNT(d.id) AS total_items
FROM tenants t
LEFT JOIN data d ON t.id = d.tenant_id
GROUP BY t.name;
