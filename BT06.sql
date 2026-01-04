DROP DATABASE IF EXISTS session05_filter;
CREATE DATABASE session05_filter;
USE session05_filter;

CREATE TABLE `products` (
    `product_id`   INT AUTO_INCREMENT PRIMARY KEY,
    `product_name` VARCHAR(255),
    `price`        DECIMAL(10,2),
    `status`       ENUM('active', 'inactive')
);

INSERT INTO `products` (`product_name`, `price`, `status`) VALUES
('Sản phẩm A1 (Rẻ)',    500000,  'active'),   
('Sản phẩm A2 (Đắt)',   5000000, 'active'),   
('Sản phẩm A3 (Ẩn)',    1500000, 'inactive'), 
('Sản phẩm 01', 1000000, 'active'), 
('Sản phẩm 02', 1100000, 'active'),
('Sản phẩm 03', 1200000, 'active'),
('Sản phẩm 04', 1300000, 'active'),
('Sản phẩm 05', 1400000, 'active'),
('Sản phẩm 06', 1500000, 'active'),
('Sản phẩm 07', 1600000, 'active'),
('Sản phẩm 08', 1700000, 'active'),
('Sản phẩm 09', 1800000, 'active'),
('Sản phẩm 10', 1900000, 'active'),
('Sản phẩm 11', 2000000, 'active'), 
('Sản phẩm 12', 2100000, 'active'),
('Sản phẩm 13', 2200000, 'active'),
('Sản phẩm 14', 2300000, 'active'),
('Sản phẩm 15', 2400000, 'active'),
('Sản phẩm 16', 2500000, 'active'),
('Sản phẩm 17', 3000000, 'active'), 
('Sản phẩm 18', 3100000, 'active');

SELECT * FROM `products`
WHERE 
    `status` = 'active' 
    AND `price` BETWEEN 1000000 AND 3000000
ORDER BY 
    `price` ASC
LIMIT 10 OFFSET 0;

SELECT * FROM `products`
WHERE 
    `status` = 'active' 
    AND `price` BETWEEN 1000000 AND 3000000
ORDER BY 
    `price` ASC
LIMIT 10 OFFSET 10;