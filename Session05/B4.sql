CREATE DATABASE ss05_b4;
USE ss05_b4;
DROP TABLE IF EXISTS Products;
CREATE TABLE Products(
	product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2),
	sold_quantity INT
);

INSERT INTO Products(product_id, product_name, price, sold_quantity)
VALUES (1, 'iPhone 15 Pro', 1900000, 120),
(2, 'Ốp lưng Silicon', 1500000, 80),
(3, 'Sạc dự phòng 20000mAh', 8000000, 40),
(4, 'MacBook Air M3', 3200000, 150),
(5, 'Chuột không dây', 1200000, 60),
(6, 'iPhone 15 Pro', 19000000, 1200),
(7, 'Ốp lưng Silicon', 15000000, 800),
(8, 'Sạc dự phòng 20000mAh', 80000000, 400),
(9, 'MacBook Air M3', 32000000, 1500),
(10, 'Chuột không dây', 12000000, 600),
(11, 'iPhone 15 Pro', 19000000, 1200),
(12, 'Ốp lưng Silicon', 15000000, 800),
(13, 'Sạc dự phòng 20000mAh', 80000000, 400),
(14, 'MacBook Air M3', 32000000, 1500),
(15, 'Chuột không dây', 12000000, 600);

SELECT * FROM Products
ORDER BY sold_quantity DESC
LIMIT 10;

SELECT * FROM Products
ORDER BY sold_quantity DESC
LIMIT 5 OFFSET 10;

SELECT * FROM Products
WHERE price < 2000000
ORDER BY sold_quantity DESC
LIMIT 10;