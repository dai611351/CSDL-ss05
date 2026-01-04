DROP DATABASE IF EXISTS session05_crm;
CREATE DATABASE session05_crm;
USE session05_crm;

CREATE TABLE `customers` (
    `customer_id` INT AUTO_INCREMENT PRIMARY KEY,
    `full_name`   VARCHAR(255),
    `email`       VARCHAR(255),
    `city`        VARCHAR(255),
    `status`      ENUM('active', 'inactive')
);

INSERT INTO `customers` (`full_name`, `email`, `city`, `status`) VALUES
('Nguyễn Văn An',  'an@gmail.com',    'Hà Nội',   'active'),
('Trần Thị Bích',  'bich@gmail.com',  'TP.HCM',   'active'),
('Lê Hoàng Cường', 'cuong@gmail.com', 'Đà Nẵng',  'inactive'),
('Phạm Minh Duy',  'duy@gmail.com',   'Hà Nội',   'inactive'),
('Hoàng Thị E',    'em@gmail.com',    'TP.HCM',   'inactive'),
('Đỗ Văn F',       'f@gmail.com',     'Hà Nội',   'active');

SELECT 
    `customer_id`, `full_name`, `email`, `city`, `status`
FROM 
    `customers`;

SELECT 
    `customer_id`, `full_name`, `email`, `city`, `status`
FROM 
    `customers`
WHERE 
    `city` = 'TP.HCM';

SELECT 
    `customer_id`, `full_name`, `email`, `city`, `status`
FROM 
    `customers`
WHERE 
    `status` = 'active' AND `city` = 'Hà Nội';

SELECT 
    `customer_id`, `full_name`, `email`, `city`, `status`
FROM 
    `customers`
ORDER BY 
    `full_name` ASC;