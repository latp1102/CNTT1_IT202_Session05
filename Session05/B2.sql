CREATE DATABASE ss05_b2;
USE ss05_b2;
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers(
	customer_id INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    city VARCHAR(255),
    status ENUM('active', 'inactive')
);

INSERT INTO Customers(customer_id, full_name, email, city ,status)
VALUES (1, 'Lê Văn A', 'levana@gmail.com', 'TP. Hà Nội', 'active'),
(2, 'Lê Văn B', 'levanb@gmail.com', 'TP. Hà Nội', 'active'),
(3, 'Lê Văn C', 'levanc@gmail.com', 'TP. HCM', 'active'),
(4, 'Lê Văn D', 'levand@gmail.com', 'TP. Thanh Hóa', 'active'),
(5, 'Lê Văn E', 'levane@gmail.com', 'TP. Ninh Bình', 'inactive');

SELECT * FROM Customers;

SELECT * FROM Customers
WHERE city = 'TP. HCM';

SELECT * FROM Customers
WHERE status = 'active' AND city = 'TP. Hà Nội';

SELECT * FROM Customers
ORDER BY full_name ASC;

