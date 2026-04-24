create database miniproject;
use miniproject;

CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Tạo bảng Sản phẩm (Product)
CREATE TABLE Product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(200) NOT NULL,
    price DECIMAL(15, 2) NOT NULL CHECK (price > 0),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

-- 4. Tạo bảng Khách hàng (Customer)
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    birthday DATE,
    gender TINYINT 
);

-- 5. Tạo bảng Đơn hàng (Order)
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2) DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);


CREATE TABLE order_detail(
order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
orders_id INT,
product_id INT,
quantity_order INT,
total_price DECIMAL(15,3),

FOREIGN KEY (orders_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES product(product_id),
UNIQUE(orders_id, product_id)
);

INSERT INTO Category (category_name) VALUES
('Điện thoại'),
('Laptop'),
('Phụ kiện'),
('Tablet');

INSERT INTO Product (product_name, price, category_id) VALUES
('iPhone 15', 25000000, 1),
('Samsung Galaxy S23', 22000000, 1),
('MacBook Air M2', 30000000, 2),
('Dell XPS 13', 28000000, 2),
('Tai nghe AirPods Pro', 5000000, 3),
('Chuột Logitech', 800000, 3),
('iPad Pro', 27000000, 4);

INSERT INTO Customer (full_name, email, birthday, gender) VALUES
('Nguyễn Văn A', 'a@gmail.com', '2000-05-10', 1),
('Trần Thị B', 'b@gmail.com', '1998-07-21', 0),
('Lê Văn C', 'c@gmail.com', '2002-03-15', 1),
('Phạm Thị D', 'd@gmail.com', '1995-12-01', 0),
('Hoàng Văn E', 'e@gmail.com', '2001-09-09', 1);

INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-10', 30000000),
(2, '2024-01-12', 22000000),
(1, '2024-02-05', 5000000),
(3, '2024-02-20', 28000000),
(4, '2024-03-01', 800000),
(5, '2024-03-15', 27000000);

INSERT INTO order_detail (orders_id, product_id, quantity_order, total_price) VALUES
(1, 3, 1, 30000000), -- MacBook
(2, 2, 1, 22000000), -- Samsung
(3, 5, 1, 5000000),  -- AirPods
(4, 4, 1, 28000000), -- Dell
(5, 6, 1, 800000),   -- Chuột
(6, 7, 1, 27000000), -- iPad

-- đơn hàng có nhiều sản phẩm
(1, 5, 1, 5000000),
(1, 6, 2, 1600000);

UPDATE Product
SET price = 26000000
WHERE product_id = 1;

UPDATE Customer
SET email = 'new@gmail.com'
WHERE customer_id = 1;

DELETE FROM order_detail
WHERE order_detail_id = 1;


select full_name, email,
case 
	when gender = 1 then 'Nam'
    else 'Nữ'
    end as gender_text
from customer;

SELECT c.category_name, COUNT(p.product_id) AS total_products
FROM Category c
JOIN Product p 
ON c.category_id = p.category_id;

-- tim ra 3 nguoi co tuoi tre nhat 
SELECT full_name,
       YEAR(NOW()) - YEAR(birthday) AS age
FROM Customer
ORDER BY age ASC
LIMIT 3;

SELECT c.category_name, COUNT(p.product_id) AS total_products
FROM Category c
JOIN Product p ON c.category_id = p.category_id
GROUP BY c.category_id
HAVING COUNT(p.product_id) >= 2;

SELECT o.order_id, c.full_name, o.order_date, o.total_amount
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id;

SELECT *
FROM Product
WHERE price > (
    SELECT AVG(price) FROM Product
);

SELECT *
FROM Customer
WHERE customer_id NOT IN (
    SELECT customer_id FROM Orders
);

SELECT *
FROM Product p1
WHERE price = (
    SELECT MAX(price)
    FROM Product p2
    WHERE p2.category_id = p1.category_id
);


