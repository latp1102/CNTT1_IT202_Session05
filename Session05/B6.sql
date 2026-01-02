CREATE DATABASE ss05_b6;
USE ss05_b6;
DROP TABLE IF EXISTS Product;
CREATE TABLE Product(
	product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2),
    status ENUM('active','inactive')
);

INSERT INTO Product(product_id, product_name, price, status)
VALUES (1,'iPhone 15 Pro', 1000000, 'active'),
(2, 'Ốp lưng Silicon', 1500000, 'active'),
(3, 'Sạc dự phòng 20000mAh', 8000000, 'inactive'),
(4, 'MacBook Air M3', 32000000, 'active'),
(5, 'Chuột không dây', 1200000, 'active'),
(6,'iPhone 15 Pro', 1000000, 'active'),
(7, 'Ốp lưng Silicon', 1500000, 'active'),
(8, 'Sạc dự phòng 20000mAh', 8000000, 'inactive'),
(9, 'MacBook Air M3', 32000000, 'active'),
(10, 'Chuột không dây', 1200000, 'active');

SELECT * FROM Product
WHERE status = 'active' 
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 0;


SELECT * FROM Product
WHERE status = 'active' 
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 5;

