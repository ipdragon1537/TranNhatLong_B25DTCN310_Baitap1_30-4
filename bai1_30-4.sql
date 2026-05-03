CREATE DATABASE bai1;
USE bai1;
CREATE TABLE teachers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(15, 2) CHECK (salary > 0)
);
CREATE TABLE courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT DEFAULT 3,
    tuition_fee DECIMAL(15, 2),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);
CREATE TABLE students (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(10)
);
CREATE TABLE enrollments (
    id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    date datetime default current_timestamp,
    score DECIMAL(4, 2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
INSERT INTO teachers (id, full_name, salary) VALUES 
(1, 'Nguyen Van A', 15000000),
(2, 'Tran Thi B', 18000000),
(3, 'Le Van IT', 20000000);
INSERT INTO courses (id, course_name, teacher_id, credits, tuition_fee) VALUES 
(1, 'Lap trinh C', 1, 3, 2000000),
(2, 'Co so du lieu', 2, 3, 2200000),
(3, 'Lập trình Web', 3, 4, 2500000),
(4, 'AI Basic', 3, 4, 3000000),
(5, 'IT Networking', 3, 3, 2100000),
(6, 'Soft Skills', NULL, 2, 1000000);
INSERT INTO students (id, full_name, date_of_birth, gender) VALUES 
(1, 'SV 01', '2004-01-01', 'Nam'), 
(2, 'SV 02', '2004-02-01', 'Nu'),
(3, 'SV 03', '2004-03-01', 'Nam'), 
(4, 'SV 04', '2004-04-01', 'Nu'),
(5, 'SV 05', '2005-05-01', 'Nam'), 
(6, 'SV 06', '2004-06-01', 'Nu'),
(7, 'SV 07', '2004-07-01', 'Nam'), 
(8, 'SV 08', '2004-08-01', 'Nu'),
(9, 'SV 09', '2004-09-01', 'Nam'), 
(10, 'SV 10', '2004-10-01', 'Nu');
INSERT INTO enrollments (id, student_id, course_id, date, score) VALUES 
(1,1,1,'2024-01-10',8), 
(2,2,1,'2024-01-10',7), 
(3,3,2,'2024-01-11',9),
(4,4,2,'2024-01-11',6), 
(5,5,3,'2024-01-12',8.5), 
(6,6,3,'2024-01-12',7.5),
(7,7,4,'2024-01-13',10), 
(8,8,4,'2024-01-13',5), 
(9,9,5,'2024-01-14',8),
(10,10,5,'2024-01-14',9), 
(11,1,2,'2024-01-15',7), 
(12,2,3,'2024-01-15',8),
(13,3,4,'2024-01-16',6), 
(14,4,5,'2024-01-16', NULL), 
(15,5,6,'2024-01-17', NULL);
SET sql_safe_updates = 0;
UPDATE teachers
SET salary = salary * 1.1
WHERE id IN (
    SELECT DISTINCT teacher_id 
    FROM courses 
    WHERE course_name LIKE '%IT%'
);
