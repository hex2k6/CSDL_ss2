create database quanlyhocsinh;
use quanlyhocsinh;
create table Student (
    student_id char(10) primary key,     
    full_name nvarchar(100) not null,     
    date_of_birth date,                 
    email varchar(100) unique              
);

insert into Student (student_id, full_name, date_of_birth, email)
values
('SV001', N'Nguyễn Văn A', '2003-05-12', 'a@gmail.com'),
('SV002', N'Trần Thị B', '2003-08-20', 'b@gmail.com'),
('SV003', N'Lê Văn C', '2002-11-01', 'c@gmail.com');

select * from Student;
select student_id, full_name
from Student;