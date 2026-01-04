DROP DATABASE IF EXISTS session05_pagination;
CREATE DATABASE session05_pagination;
USE session05_pagination;

CREATE TABLE `orders` (
    `order_id`     INT AUTO_INCREMENT PRIMARY KEY,
    `customer_id`  INT,
    `total_amount` DECIMAL(10,2),
    `order_date`   DATE,
    `status`       ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO `orders` (`customer_id`, `total_amount`, `order_date`, `status`) VALUES
(1, 100000, '2024-03-20', 'pending'),   
(2, 200000, '2024-03-19', 'completed'),
(3, 150000, '2024-03-18', 'cancelled'), 
(4, 300000, '2024-03-17', 'completed'),
(5, 500000, '2024-03-16', 'pending'),
(1, 120000, '2024-03-15', 'completed'),
(2, 220000, '2024-03-14', 'completed'),
(3, 320000, '2024-03-13', 'cancelled'), 
(4, 420000, '2024-03-12', 'pending'),
(5, 520000, '2024-03-11', 'completed'),
(1, 110000, '2024-03-10', 'completed'),
(2, 210000, '2024-03-09', 'pending'),
(3, 310000, '2024-03-08', 'completed'),
(4, 410000, '2024-03-07', 'completed'),
(5, 510000, '2024-03-06', 'pending'),
(1, 600000, '2024-03-05', 'cancelled'), 
(2, 700000, '2024-03-04', 'completed'),
(3, 800000, '2024-03-03', 'completed'),
(4, 900000, '2024-03-02', 'pending'),
(5, 950000, '2024-03-01', 'completed');

SELECT * FROM `orders`
WHERE `status` != 'cancelled'
ORDER BY `order_date` DESC
LIMIT 5 OFFSET 0;

SELECT * FROM `orders`
WHERE `status` != 'cancelled'
ORDER BY `order_date` DESC
LIMIT 5 OFFSET 5;

SELECT * FROM `orders`
WHERE `status` != 'cancelled'
ORDER BY `order_date` DESC
LIMIT 5 OFFSET 10;