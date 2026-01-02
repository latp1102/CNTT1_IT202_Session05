CREATE DATABASE ss05_b1;
USE ss05_b1;
DROP TABLE IF EXISTS Product;
CREATE TABLE Product(
	product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2),
    stock INT,
    status ENUM('active','inactive')
);

INSERT INTO Product(product_id, product_name, price, stock, status)
VALUES (1,'iPhone 15 Pro', 25000000.00, 10, 'active'),
(2, 'Ốp lưng Silicon', 150000.00, 100, 'active'),
(3, 'Sạc dự phòng 20000mAh', 800000.00, 50, 'inactive'),
(4, 'MacBook Air M3', 32000000.00, 5, 'active'),
(5, 'Chuột không dây', 1200000.00, 30, 'active');
SELECT * FROM Product;
SELECT * FROM Product
WHERE status = 'active';

SELECT * FROM Product
WHERE price > 1000000;

SELECT * FROM Product
WHERE status = 'active'
ORDER BY price ASC;
