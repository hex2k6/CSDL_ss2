DROP DATABASE IF EXISTS quanlyhocsinhvamonhoc;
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

CREATE TABLE Enrollment (
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    enroll_date DATE NOT NULL,

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Student VALUES
(1, N'Nguyễn Văn A'),
(2, N'Trần Thị B'),
(3, N'Lê Văn C');

INSERT INTO Subject VALUES
(101, N'Cơ sở dữ liệu', 3),
(102, N'Lập trình C', 4),
(103, N'Mạng máy tính', 3);

INSERT INTO Enrollment VALUES
(1, 101, '2024-09-01'),
(1, 102, '2024-09-02'),
(2, 101, '2024-09-01'),
(3, 103, '2024-09-03');

SELECT * FROM Student;
SELECT * FROM Subject;
SELECT * FROM Enrollment;