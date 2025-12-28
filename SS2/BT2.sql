CREATE DATABASE quanlyhocsinhvamonhoc;
USE quanlyhocsinhvamonhoc;
CREATE TABLE Student (
    student_id INT PRIMARY KEY,         
    full_name NVARCHAR(100) NOT NULL     
);

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,          
    subject_name NVARCHAR(100) UNIQUE,   
    credit INT CHECK (credit > 0)          
);
INSERT INTO Student (student_id, full_name)
VALUES
(1, N'Nguyễn Văn A'),
(2, N'Trần Thị B'),
(3, N'Lê Văn C');

INSERT INTO Subject (subject_id, subject_name, credit)
VALUES
(101, N'Cơ sở dữ liệu', 3),
(102, N'Lập trình C', 4),
(103, N'Mạng máy tính', 3);

SELECT * FROM Student;
SELECT * FROM Subject;
