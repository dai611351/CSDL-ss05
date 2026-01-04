DROP DATABASE IF EXISTS session05_products_v2;
CREATE DATABASE session05_products_v2;
USE session05_products_v2;

CREATE TABLE `products` (
    `product_id`    INT AUTO_INCREMENT PRIMARY KEY,
    `product_name`  VARCHAR(255),
    `price`         DECIMAL(10,2),
    `stock`         INT,
    `status`        ENUM('active', 'inactive'),
    `sold_quantity` INT
);

INSERT INTO `products` (`product_name`, `price`, `stock`, `status`, `sold_quantity`) VALUES
('iPhone 15 Pro Max', 30000000, 50,  'active', 120),
('Samsung S24 Ultra', 28000000, 40,  'active', 90),
('Chuột Logitech',    500000,   200, 'active', 1500),
('Bàn phím cơ',       1500000,  100, 'active', 300),
('Tai nghe Sony',     2500000,  30,  'active', 80),
('Ốp lưng iPhone',    100000,   500, 'active', 2000),
('Cáp sạc Type-C',    150000,   300, 'active', 1200),
('Laptop Dell XPS',   25000000, 10,  'active', 15),
('Macbook Air M2',    22000000, 20,  'active', 45),
('Sạc dự phòng',      400000,   150, 'active', 600),
('Loa Bluetooth',     900000,   60,  'active', 250),
('Màn hình LG 24"',   3500000,  25,  'active', 70),
('Webcam 4K',         1800000,  40,  'active', 110),
('Đế tản nhiệt',      250000,   80,  'active', 400),
('Lót chuột',         50000,    1000,'active', 3000),
('USB 64GB',          120000,   200, 'active', 500);

SELECT 
    `product_id`, `product_name`, `price`, `sold_quantity`
FROM 
    `products`
ORDER BY 
    `sold_quantity` DESC
LIMIT 10;

SELECT 
    `product_id`, `product_name`, `price`, `sold_quantity`
FROM 
    `products`
ORDER BY 
    `sold_quantity` DESC
LIMIT 5 OFFSET 10;

SELECT 
    `product_id`, `product_name`, `price`, `sold_quantity`
FROM 
    `products`
WHERE 
    `price` < 2000000
ORDER BY 
    `sold_quantity` DESC;