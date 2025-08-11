CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL
);
CREATE TABLE members (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE borrows (
    id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES members(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);
-- Books
INSERT INTO books (title, author) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald'),
('1984', 'George Orwell'),
('To Kill a Mockingbird', 'Harper Lee');

-- Members
INSERT INTO members (name) VALUES
('Alice Johnson'),
('Bob Smith');

-- Borrows
INSERT INTO borrows (member_id, book_id, borrow_date, return_date) VALUES
(1, 1, '2025-08-01', '2025-08-10'),
(1, 2, '2025-08-05', NULL), -- still borrowed
(2, 3, '2025-08-03', '2025-08-20');
SELECT b.title, m.name, br.borrow_date
FROM borrows br
JOIN books b ON br.book_id = b.id
JOIN members m ON br.member_id = m.id
WHERE br.return_date IS NULL;
SELECT b.title, br.borrow_date, br.return_date
FROM borrows br
JOIN books b ON br.book_id = b.id
WHERE br.member_id = 1
ORDER BY br.borrow_date DESC;
SELECT m.name, b.title,
       CASE
           WHEN br.return_date IS NULL THEN 
               GREATEST(DATEDIFF(CURDATE(), br.borrow_date) - 14, 0)
           ELSE
               GREATEST(DATEDIFF(br.return_date, br.borrow_date) - 14, 0)
       END AS overdue_days,
       CASE
           WHEN br.return_date IS NULL THEN 
               GREATEST(DATEDIFF(CURDATE(), br.borrow_date) - 14, 0) * 1
           ELSE
               GREATEST(DATEDIFF(br.return_date, br.borrow_date) - 14, 0) * 1
       END AS fine_amount
FROM borrows br
JOIN books b ON br.book_id = b.id
JOIN members m ON br.member_id = m.id;
SELECT b.title, COUNT(*) AS borrow_count
FROM borrows br
JOIN books b ON br.book_id = b.id
GROUP BY b.id, b.title
ORDER BY borrow_count DESC;
