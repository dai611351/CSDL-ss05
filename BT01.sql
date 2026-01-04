DROP DATABASE IF EXISTS session05_library;
CREATE DATABASE session05_library;
USE session05_library;

CREATE TABLE `Reader` (
    `reader_id`     INT AUTO_INCREMENT PRIMARY KEY,
    `reader_name`   VARCHAR(100) NOT NULL,
    `phone`         VARCHAR(15) UNIQUE,
    `register_date` DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE `Book` (
    `book_id`       INT PRIMARY KEY,
    `book_title`    VARCHAR(150) NOT NULL,
    `author`        VARCHAR(100),
    `publish_year`  INT,
    CONSTRAINT `chk_publish_year` CHECK (`publish_year` >= 1900)
);

CREATE TABLE `Borrow` (
    `reader_id`     INT NOT NULL,
    `book_id`       INT NOT NULL,
    `borrow_date`   DATE DEFAULT (CURRENT_DATE),
    `return_date`   DATE,
    PRIMARY KEY (`reader_id`, `book_id`, `borrow_date`),
    CONSTRAINT `fk_borrow_reader` FOREIGN KEY (`reader_id`) REFERENCES `Reader`(`reader_id`)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT `fk_borrow_book` FOREIGN KEY (`book_id`) REFERENCES `Book`(`book_id`)
        ON UPDATE CASCADE ON DELETE CASCADE
);

ALTER TABLE `Reader` ADD COLUMN `email` VARCHAR(100) UNIQUE;
ALTER TABLE `Book` MODIFY COLUMN `author` VARCHAR(150);
ALTER TABLE `Borrow` ADD CONSTRAINT `chk_return_date` CHECK (`return_date` IS NULL OR `return_date` >= `borrow_date`);

INSERT INTO `Reader` (`reader_id`, `reader_name`, `phone`, `email`, `register_date`) VALUES
(1, 'Nguyễn Văn An',  '0901234567', 'an.nguyen@gmail.com',  '2024-09-01'),
(2, 'Trần Thị Bình',  '0912345678', 'binh.tran@gmail.com',  '2024-09-05'),
(3, 'Lê Minh Châu',   '0923456789', 'chau.le@gmail.com',    '2024-09-10');

INSERT INTO `Book` (`book_id`, `book_title`, `author`, `publish_year`) VALUES
(101, 'Lập trình C căn bản', 'Nguyễn Văn A', 2018),
(102, 'Cơ sở dữ liệu',       'Trần Thị B',    2020),
(103, 'Lập trình Java',      'Lê Minh C',     2019),
(104, 'Hệ quản trị MySQL',   'Phạm Văn D',    2021);

INSERT INTO `Borrow` (`reader_id`, `book_id`, `borrow_date`, `return_date`) VALUES
(1, 101, '2024-09-15', NULL),
(1, 102, '2024-09-15', '2024-09-25'),
(2, 103, '2024-09-18', NULL);

SELECT 
    `reader_id`, `reader_name`, `email`, `phone` 
FROM 
    `Reader`;

SELECT 
    `book_id`, `book_title`, `author`, `publish_year` 
FROM 
    `Book`;

SELECT 
    r.`reader_name` AS 'Người mượn',
    b.`book_title` AS 'Tên sách',
    br.`borrow_date` AS 'Ngày mượn',
    br.`return_date` AS 'Ngày trả',
    CASE 
        WHEN br.`return_date` IS NULL THEN 'Đang mượn'
        ELSE 'Đã trả'
    END AS 'Trạng thái'
FROM 
    `Borrow` br
JOIN 
    `Reader` r ON br.`reader_id` = r.`reader_id`
JOIN 
    `Book` b ON br.`book_id` = b.`book_id`
ORDER BY 
    br.`borrow_date` DESC;