CREATE DATABASE BTTH2
USE BTTH2

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    CONSTRAINT fk_books_authors
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    registration_date DATE DEFAULT CURRENT_DATE
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Đăng Kho', 2007, 'Việt Nam'),
('Justin Kho', 2000, 'Anh'),
('Jimmy Kho', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Conan', 'Trinh thám', 1, 80000, 1990),
('Cậu vàng', 'Văn học', 1, 90000, 2008),
('Tàu ngầm sắt màu đen', 'Trinh thám', 2, 100000, 1934),
('Vụ án mạng', 'Trinh thám', 2, 100000, 1936),
('Kỹ năng sống', 'Kỹ năng', 3, 100000, 1936),
('Bố già', 'Hài', 3, 95000, 1948),
('Viên đạn đỏ', 'Trinh thám', 3, 100000, 1950),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 80000, 2010);

INSERT INTO customers (full_name, email, phone) VALUES
('Trần Thị A', 'a@gmail.com', '0900000001'),
('Nguyễn Thị B', 'b@gmail.com', '0900000002'),
('Lê Thị C', 'c@gmail.com', '0900000003'),
('Phạm Thị D', 'd@gmail.com', '0900000004'),
('Hoàng Thị E', 'e@gmail.com', '0900000005');

-- thêm khách hàng có email trùng
INSERT INTO customers (full_name, email, phone) VALUES
('Test Trùng Email', 'a@gmail.com', '0901010101');

-- Kết quả:
-- ERROR: Duplicate entry 'a@gmail.com' for key 'customers.email'

-- Giải thích:
-- Do cột email có UNIQUE,
-- nên hệ thống không cho phép 2 khách hàng có cùng email.