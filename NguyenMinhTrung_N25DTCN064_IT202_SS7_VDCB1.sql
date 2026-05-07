-- Phân tích: Giải thích bản chất toán học của toán tử = khi kết hợp với Subquery. Vì sao việc ông A có nhiều khóa học lại làm sập hệ thống?
-- Bản chất của toán tử toán học = khi kết hợp với Subquery là chỉ sử dụng khi subquery trả về một giá trị duy nhất để làm giá trị trung gian 
-- cho truy vấn cha để truy vấn cha xử lý.
-- Việc ông A có nhiều khóa học làm sập hệ thống là vì: Khi ông A chỉ có 1 khóa học thì đoạn truy vấn trên chắc chắn đúng khi chỉ có 1 giá trị
-- duy nhất còn khi ông A có nhiều khóa học hơn kết quả của subquery trả về một cột nhiều hàng chính vì thế mà toán tử = gây sai xảy ra lỗi 

-- Thực thi: Viết lại câu lệnh SQL để vá lỗi, đảm bảo dù ông A có 1 hay 100 khóa học thì code vẫn chạy đúng.
CREATE DATABASE courses_instructor;
USE courses_instructor;

CREATE TABLE instructors (
	id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL
);

CREATE TABLE courses (
	id INT PRIMARY KEY AUTO_INCREMENT,
    instructor_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    price DECIMAL(12,2) NOT NULL DEFAULT 0
);

INSERT INTO instructors (full_name) VALUES
('Nguyễn Minh A'),
('Trần Thị B'),
('Lê Văn C'),
('Phạm Minh D'),
('Nguyễn Văn A');

INSERT INTO courses (instructor_id, title, price) VALUES
-- Ông A có nhiều khóa học
(1, 'Java Core', 3000000),
(1, 'Spring Boot', 3500000),
(2, 'Database SQL', 3000000),

-- B có 1 khóa học
(3, 'Python Basic', 4000000),
(3, 'ReactJS', 3600000);


-- C có nhiều khóa học
INSERT INTO courses (instructor_id, title) VALUES
(4, 'HTML');

INSERT INTO courses (instructor_id, title, price) VALUES
(5, 'NodeJS', 399000),
(5, 'Backend Developer', 4900000);

SELECT title, price
FROM courses
WHERE price IN (SELECT price FROM courses WHERE instructor_id = 5);