-- PHẦN 1 :Tạo CSDL và các bảng 
CREATE DATABASE KhaoSat02_002;
USE KhaoSat02_002;

CREATE TABLE Movies (
    movie_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(150) NOT NULL UNIQUE,
    genre VARCHAR(50) NOT NULL,
    duration INT NOT NULL CHECK (duration > 0),
    ticket_price DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Coming Soon',
    release_year INT
);

CREATE TABLE Customers (
    customer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    customer_type VARCHAR(50) NOT NULL
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id VARCHAR(5) NOT NULL,
    customer_id VARCHAR(5) NOT NULL,
    booking_date DATE NOT NULL,
    seat_number VARCHAR(10),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);
-- PHẦN 2: Chèn dữ liệu và Thao tác 
-- BẢNG Movies 
INSERT INTO Movies 
VALUES
('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000.00, 'Showing', 2024),
('V02', 'Dune 2', 'Hành động', 166, 120000.00, 'Ended', 2024),
('V03', 'Conan 27', 'Hoạt hình', 110, 90000.00, 'Showing', 2024),
('V04', 'Mai', 'Tâm lý', 131, 100000.00, 'Ended', 2024),
('V05', 'Joker 2', 'Tâm lý', 138, 150000.00, 'Showing', 2024) ;

-- BẢNG Customers
INSERT INTO Customers 
VALUES
('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP');

-- BẢNG  Bookings 
INSERT INTO Bookings 
VALUES
('V01', 'C01', '2025-11-10', 'A12'),
('V03', 'C03', '2025-11-12', 'B05'),
('V05', 'C05', '2025-11-15', 'F01'),
('V01', 'C02', '2025-12-01', 'A13'),
('V03', 'C01', '2025-12-05', 'C10'),
('V05', 'C04', '2025-12-10', 'G08');

-- BẢNG Payments 
INSERT INTO Payments 
VALUES
(1, 100000.00, 'Ví điện tử'),
(2, 90000.00, 'Tiền mặt'),
(3, 150000.00, 'Thẻ');

UPDATE Customers
SET customer_type = 'VIP'
WHERE customer_id = 'C02';

UPDATE Movies
SET ticket_price = ticket_price * 0.95
WHERE genre = 'Tâm lý';

DELETE FROM Payments
WHERE amount < 100000;

UPDATE Movies
SET status = 'Ended'
WHERE release_year < 2024;

UPDATE Bookings
SET seat_number = 'S00'
WHERE customer_id = 'C01'
AND booking_date BETWEEN '2025-11-01' AND '2025-11-30'
AND (seat_number IS NULL OR seat_number = '');

-- PHẦN 3
-- CƠ BẢN
-- 1
SELECT * 
FROM Movies
WHERE ticket_price BETWEEN 80000 AND 120000;
  
 -- 2 
SELECT full_name, email
FROM Customers
WHERE full_name LIKE 'Nguyễn%';

-- 3
SELECT title, genre
FROM Movies
ORDER BY duration DESC;

-- 4
SELECT * 
FROM Movies
ORDER BY release_year DESC
LIMIT 3;

-- 5
SELECT * 
FROM Bookings
WHERE MONTH(booking_date) = 11 AND YEAR(booking_date) = 2025;

-- 6
SELECT * 
FROM Movies
WHERE title LIKE 'L%' OR title LIKE '%i';

-- 7
SELECT * 
FROM Bookings
WHERE booking_date BETWEEN '2025-11-01' AND '2025-12-15';

-- 8
SELECT * 
FROM Customers
ORDER BY full_name ASC;

-- NÂNG CAO
-- 1
SELECT b.*, c.full_name, c.customer_type
FROM Bookings b
JOIN Customers c ON b.customer_id = c.customer_id
WHERE c.customer_type = 'VIP';

-- 2
SELECT genre, COUNT(*) AS total_movies
FROM Movies
GROUP BY genre;

-- 3