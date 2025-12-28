
DROP DATABASE IF EXISTS thongtingiangday;
CREATE DATABASE thongtingiangday;
USE thongtingiangday;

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

    FOREIGN KEY (student_id)
        REFERENCES Student(student_id),

    FOREIGN KEY (subject_id)
        REFERENCES Subject(subject_id)
);


CREATE TABLE Lecturer (
    lecturer_id INT PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

ALTER TABLE Subject
ADD lecturer_id INT;

ALTER TABLE Subject
ADD CONSTRAINT fk_subject_lecturer
FOREIGN KEY (lecturer_id)
REFERENCES Lecturer(lecturer_id);

INSERT INTO Student VALUES
(1, N'Nguyễn Văn A'),
(2, N'Trần Thị B'),
(3, N'Lê Văn C');

INSERT INTO Lecturer VALUES
(1, N'Nguyễn Văn Thầy', 'thay.a@gmail.com'),
(2, N'Trần Thị Cô', 'co.b@gmail.com');

INSERT INTO Subject (subject_id, subject_name, credit, lecturer_id) VALUES
(101, N'Cơ sở dữ liệu', 3, 1),
(102, N'Lập trình C', 4, 1),
(103, N'Mạng máy tính', 3, 2);

INSERT INTO Enrollment VALUES
(1, 101, '2024-09-01'),
(1, 102, '2024-09-02'),
(2, 101, '2024-09-01'),
(3, 103, '2024-09-03');



SELECT * FROM Student;

SELECT * FROM Lecturer;

SELECT 
    s.subject_id,
    s.subject_name,
    s.credit,
    l.full_name AS lecturer_name
FROM Subject s
JOIN Lecturer l ON s.lecturer_id = l.lecturer_id;

SELECT * FROM Enrollment;
