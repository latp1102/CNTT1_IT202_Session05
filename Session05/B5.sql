CREATE DATABASE ss05_b5;
USE ss05_b5;

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
	order_id INT PRIMARY KEY,
    customer_name VARCHAR(255),
    order_date DATETIME,
    status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO Orders(order_id, customer_name, order_date, status)
VALUES (1, 'A', '2024-01-01 10:00:00', 'completed'),
(2, 'B', '2024-01-02 11:00:00', 'pending'),
(3, 'C', '2024-01-03 09:00:00', 'cancelled'),
(4, 'D', '2024-01-04 14:00:00', 'completed'),
(5, 'E', '2024-01-05 15:00:00', 'pending'),
(6, 'Đ', '2024-01-06 08:00:00', 'completed'),
(7, 'M', '2024-01-07 16:00:00', 'pending'),
(8, 'N', '2024-01-08 17:00:00', 'completed'),
(9, 'P', '2024-01-09 18:00:00', 'pending'),
(10, 'Quân', '2024-01-10 19:00:00', 'completed'),
(11, 'Trang', '2024-01-11 20:00:00', 'pending'),
(12, 'Vy', '2024-01-12 21:00:00', 'completed'),
(13, 'Yến', '2024-01-13 22:00:00', 'pending'),
(14, 'Khoa', '2024-01-14 23:00:00', 'completed'),
(15, 'Long', '2024-01-15 09:30:00', 'pending');

SELECT * FROM Orders
WHERE status != 'cancelled'
ORDER BY order_id DESC
LIMIT 5 OFFSET 0;

SELECT * FROM Orders
WHERE status != 'cancelled'
ORDER BY order_id DESC
LIMIT 5 OFFSET 5;

SELECT * FROM Orders
WHERE status != 'cancelled'
ORDER BY order_id DESC
LIMIT 5 OFFSET 10;