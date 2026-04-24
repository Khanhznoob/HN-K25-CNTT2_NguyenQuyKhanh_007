CREATE DATABASE hkt_db;
USE hkt_db;

-- 1.
CREATE TABLE Customers(
	customer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL
);

CREATE TABLE Brands(
	brand_id VARCHAR(5) PRIMARY KEY,
    brand_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Products(
	product_id VARCHAR(5) PRIMARY KEY,
    product_name VARCHAR(100) UNIQUE NOT NULL,
    brand_id VARCHAR(5) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    FOREIGN KEY (brand_id) REFERENCES Brands(brand_id)
);

CREATE TABLE Orders(
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id VARCHAR(5) NOT NULL,
    product_id VARCHAR(5) NOT NULL,
    status VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 2.
Insert into Customers(customer_id, full_name, email, phone)
Values
('C01', 'Nguyễn Văn An', 'an.nv@gmail.com', '0911111111'),
('C02', 'Nguyễn Thị Mai', 'mai.nt@gmail.com', '0922222222'),
('C03', 'Trần Quang Hải', 'hai.tq@gmail.com', '0933333333'),
('C04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0944444444'),
('C05', 'Vũ Đức Đam', 'dam.vd@gmail.com', '0955555555');

INSERT INTO Brands(brand_id, brand_name)
VALUES
('B01', 'Apple'),
('B02', 'Samsung'),
('B03', 'Sony'),
('B04', 'Dell');

INSERT INTO Products(product_id, product_name, brand_id, price, stock)
VALUES 
('P01', 'iPhone 15 Pro Max', 'B01', 30000000.00, 10),
('P02', 'MacBook Pro M3', 'B01', 45000000.00, 5),
('P03', 'Galaxy S24 Ultra', 'B02', 25000000.00, 20),
('P04', 'PlayStation 5', 'B03', 15000000.00, 8),
('P05', 'Dell XPS 15', 'B04', 35000000.00, 15);

INSERT INTO Orders(customer_id, product_id, status, order_date)
VALUES
('C01', 'P01', 'Pending', '2025-10-01'),
('C02', 'P03', 'Completed', '2025-10-02'),
('C03', 'P02', 'Completed', '2025-10-03'),
('C04', 'P05', 'Cancelled', '2025-10-04'),
('C05', 'P01', 'Pending', '2025-10-05');

-- 3.
UPDATE Products
SET  price = price * 1.05 
WHERE product_id = 'P05';

UPDATE Products
SET stock = stock + 10 
WHERE product_id = 'P05';
-- 4. 
UPDATE Customers
SET phone = '0999999999'
WHERE customer_id = 'C03';

-- 5. 
DELETE FROM ORDERS
WHERE order_date < '2025-10-03' and status = 'Completed';

-- 6.
SELECT product_id, product_name, price 
FROM Products
WHERE price BETWEEN 15000000 AND 30000000 and stock > 0;

-- 7. 
SELECT full_name, email
FROM Customers
WHERE full_name LIKE 'Nguyễn%';

-- 8. 
SELECT order_id, customer_id, order_date
FROM Orders
ORDER BY order_date DESC;

-- 9.
SELECT *
FROM Products
ORDER BY price DESC
LIMIT 3;

-- 10. 
SELECT product_name, stock
FROM Products
LIMIT 2
OFFSET 2;

-- 11. 
SELECT o.order_id, c.full_name, p.product_name, o.order_date
FROM ORDERS o
JOIN customers c on c.customer_id = o.customer_id 
JOIN Products p on p.product_id= o.product_id
WHERE o.status = 'PENDING';

-- 12. 
SELECT b.brand_name, p.product_name
FROM Products p 
LEFT JOIN Brands b on b.brand_id = p.brand_id;

-- 13.
SELECT status, count(status) total_orders
FROM orders
GROUP BY status ;

-- 14. 

-- 15. 
SELECT product_id, product_name, price
FROM Products
WHERE price < (SELECT avg(price) as avg_price from Products);

-- 16. 
select c.full_name, c.phone
from Customers c
JOIN Orders o on c.customer_id = o.customer_id
and product_id = 'P01';