CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE brands (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    image_url VARCHAR(255),
    category_id INT NOT NULL,
    brand_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id),
    FOREIGN KEY (brand_id) REFERENCES brands(id)
);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_brand ON products(brand_id);
CREATE INDEX idx_products_price ON products(price);
-- Categories
INSERT INTO categories (name) VALUES
('Electronics'), ('Apparel'), ('Home Appliances');

-- Brands
INSERT INTO brands (name) VALUES
('Apple'), ('Nike'), ('Samsung'), ('LG');

-- Products
INSERT INTO products (name, description, price, stock, image_url, category_id, brand_id)
VALUES
('iPhone 15', 'Latest iPhone model with advanced camera', 999.99, 50, 'images/iphone15.jpg', 1, 1),
('Nike Air Max', 'Comfortable running shoes', 149.99, 120, 'images/nike_airmax.jpg', 2, 2),
('Samsung Smart TV', '55-inch 4K UHD Smart TV', 799.99, 30, 'images/samsung_tv.jpg', 1, 3),
('LG Washing Machine', 'Front load washing machine', 499.99, 20, 'images/lg_wash.jpg', 3, 4);
SELECT p.id, p.name, p.price, p.stock, p.image_url,
       c.name AS category, b.name AS brand
FROM products p
JOIN categories c ON p.category_id = c.id
JOIN brands b ON p.brand_id = b.id;
SELECT p.name, p.price
FROM products p
JOIN categories c ON p.category_id = c.id
WHERE c.name = 'Electronics';
SELECT p.name, p.price
FROM products p
JOIN brands b ON p.brand_id = b.id
WHERE b.name = 'Apple';
SELECT name, price
FROM products
WHERE price BETWEEN 500 AND 1000;
SELECT p.name, p.price
FROM products p
JOIN categories c ON p.category_id = c.id
JOIN brands b ON p.brand_id = b.id
WHERE c.name = 'Electronics'
  AND b.name = 'Apple'
  AND p.price <= 1000;
SELECT name, price, stock
FROM products
WHERE stock > 0;
