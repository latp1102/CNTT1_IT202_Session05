CREATE DATABASE ss05_b3;
USE ss05_b3;
DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
	order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    total_amount DECIMAL(10,2),
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO Orders(order_id, customer_id, total_amount, order_date, status)
VALUES (001, 1, 5000001, '2025-12-31', 'completed'),
(002, 2, 4000001, '2025-12-30', 'completed'),
(003, 3, 3000001, '2025-12-29', 'completed'),
(004, 4, 200000, '2025-12-28', 'completed'),
(005, 5, 1000001, '2025-12-27', 'pending');

SELECT * FROM Orders
WHERE status = 'completed';

SELECT * FROM Orders
WHERE total_amount > 5000000;

SELECT * FROM Orders
LIMIT 5;

SELECT * FROM Orders
WHERE status = 'completed'
ORDER BY total_amount DESC;
