DROP DATABASE IF EXISTS session05_orders;
CREATE DATABASE session05_orders;
USE session05_orders;

CREATE TABLE `orders` (
    `order_id`     INT AUTO_INCREMENT PRIMARY KEY,
    `customer_id`  INT,
    `total_amount` DECIMAL(10,2),
    `order_date`   DATE,
    `status`       ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO `orders` (`customer_id`, `total_amount`, `order_date`, `status`) VALUES
(1, 1500000,  '2024-01-10', 'completed'),
(2, 6000000,  '2024-01-12', 'pending'),
(3, 200000,   '2024-01-15', 'cancelled'),
(1, 8500000,  '2024-02-01', 'completed'),
(4, 3000000,  '2024-02-05', 'completed'),
(2, 12000000, '2024-02-10', 'pending'),
(5, 450000,   '2024-02-11', 'completed');

SELECT 
    `order_id`, `customer_id`, `total_amount`, `order_date`, `status`
FROM 
    `orders`
WHERE 
    `status` = 'completed';

SELECT 
    `order_id`, `customer_id`, `total_amount`, `order_date`, `status`
FROM 
    `orders`
WHERE 
    `total_amount` > 5000000;

SELECT 
    `order_id`, `customer_id`, `total_amount`, `order_date`, `status`
FROM 
    `orders`
ORDER BY 
    `order_date` DESC
LIMIT 5;

SELECT 
    `order_id`, `customer_id`, `total_amount`, `order_date`, `status`
FROM 
    `orders`
WHERE 
    `status` = 'completed'
ORDER BY 
    `total_amount` DESC;