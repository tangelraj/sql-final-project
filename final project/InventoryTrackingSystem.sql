CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    stock INT DEFAULT 0 CHECK (stock >= 0)
);
CREATE TABLE suppliers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL
);
CREATE TABLE inventory_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    supplier_id INT,
    action ENUM('IN', 'OUT') NOT NULL,
    qty INT NOT NULL CHECK (qty > 0),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);
-- Products
INSERT INTO products (name, stock) VALUES
('iPhone 15', 50),
('Nike Air Max', 120),
('Samsung Smart TV', 30);

-- Suppliers
INSERT INTO suppliers (name) VALUES
('Apple Inc.'), ('Nike Ltd'), ('Samsung Electronics');
DELIMITER $$

CREATE TRIGGER trg_update_stock_after_log
AFTER INSERT ON inventory_logs
FOR EACH ROW
BEGIN
    IF NEW.action = 'IN' THEN
        UPDATE products
        SET stock = stock + NEW.qty
        WHERE id = NEW.product_id;
    ELSEIF NEW.action = 'OUT' THEN
        UPDATE products
        SET stock = stock - NEW.qty
        WHERE id = NEW.product_id;
    END IF;
END $$

DELIMITER ;
INSERT INTO inventory_logs (product_id, supplier_id, action, qty)
VALUES (1, 1, 'IN', 20);  -- Add 20 iPhones
INSERT INTO inventory_logs (product_id, action, qty)
VALUES (1, 'OUT', 5);  -- Sold 5 iPhones
SELECT 
    id AS product_id,
    name AS product_name,
    stock,
    CASE 
        WHEN stock = 0 THEN 'OUT OF STOCK - URGENT'
        WHEN stock < 10 THEN 'LOW STOCK - REORDER SOON'
        ELSE 'IN STOCK'
    END AS stock_status
FROM products;
SELECT il.id, p.name AS product_name, s.name AS supplier_name, 
       il.action, il.qty, il.timestamp
FROM inventory_logs il
LEFT JOIN products p ON il.product_id = p.id
LEFT JOIN suppliers s ON il.supplier_id = s.id
ORDER BY il.timestamp DESC;
SELECT id, name, stock
FROM products
WHERE stock < 10;
