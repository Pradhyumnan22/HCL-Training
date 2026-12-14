DROP DATABASE IF EXISTS assessment2_courses;
CREATE DATABASE assessment2_courses;
USE assessment2_courses;

CREATE TABLE Student (student_id INT PRIMARY KEY, student_name VARCHAR(100) NOT NULL, department VARCHAR(50) NOT NULL, email VARCHAR(100) NOT NULL UNIQUE, admission_date DATE NOT NULL);
CREATE TABLE Course (course_id INT PRIMARY KEY, course_name VARCHAR(100) NOT NULL, category VARCHAR(50) NOT NULL, course_fee DECIMAL(10,2) NOT NULL CHECK (course_fee > 0));
CREATE TABLE Enrollment (enrollment_id INT PRIMARY KEY, student_id INT NOT NULL, course_id INT NOT NULL, enrollment_date DATE NOT NULL, status VARCHAR(20) NOT NULL CHECK (status IN ('ENROLLED','COMPLETED','DROPPED')), UNIQUE(student_id,course_id), FOREIGN KEY(student_id) REFERENCES Student(student_id), FOREIGN KEY(course_id) REFERENCES Course(course_id));
CREATE TABLE Payment (payment_id INT PRIMARY KEY, enrollment_id INT NOT NULL UNIQUE, amount DECIMAL(10,2) NOT NULL CHECK (amount > 0), payment_date DATE NOT NULL, payment_status VARCHAR(20) NOT NULL CHECK (payment_status IN ('PAID','PENDING','FAILED')), FOREIGN KEY(enrollment_id) REFERENCES Enrollment(enrollment_id));

INSERT INTO Student VALUES
(1,'Asha Rao','Computer Science','asha@edu.test','2023-06-01'),(2,'Ravi Kumar','Commerce','ravi@edu.test','2023-06-02'),(3,'Meera Shah','Computer Science','meera@edu.test','2023-06-03'),(4,'Kiran Das','Physics','kiran@edu.test','2023-06-04'),(5,'Nila Roy','Commerce','nila@edu.test','2023-06-05'),(6,'Dev Singh','Computer Science','dev@edu.test','2023-06-06'),(7,'Ishaan Ali','Physics','ishaan@edu.test','2023-06-07'),(8,'Tara Bose','Commerce','tara@edu.test','2023-06-08'),(9,'Arun Nair','Physics','arun@edu.test','2023-06-09'),(10,'Pooja Iyer','Computer Science','pooja@edu.test','2023-06-10');
INSERT INTO Course VALUES (101,'Java Programming','Programming',5000),(102,'Database Systems','Database',6500),(103,'Web Development','Programming',5500),(104,'Data Structures','Programming',6000),(105,'Software Engineering','Engineering',4500);
INSERT INTO Enrollment VALUES
(1,1,101,'2024-01-01','COMPLETED'),(2,1,102,'2024-01-02','ENROLLED'),(3,2,101,'2024-01-03','ENROLLED'),(4,2,104,'2024-01-04','COMPLETED'),(5,3,101,'2024-01-05','COMPLETED'),(6,3,103,'2024-01-06','ENROLLED'),(7,4,102,'2024-01-07','DROPPED'),(8,4,105,'2024-01-08','ENROLLED'),(9,5,103,'2024-01-09','ENROLLED'),(10,5,104,'2024-01-10','COMPLETED'),(11,6,101,'2024-01-11','ENROLLED'),(12,7,102,'2024-01-12','COMPLETED'),(13,8,103,'2024-01-13','ENROLLED'),(14,9,104,'2024-01-14','COMPLETED'),(15,10,105,'2024-01-15','ENROLLED');
INSERT INTO Payment VALUES (1,1,5000,'2024-01-02','PAID'),(2,2,6500,'2024-01-03','PENDING'),(3,3,5000,'2024-01-04','PAID'),(4,4,6000,'2024-01-05','PAID'),(5,5,5000,'2024-01-06','PAID'),(6,6,5500,'2024-01-07','PENDING'),(7,7,6500,'2024-01-08','FAILED'),(8,8,4500,'2024-01-09','PAID'),(9,9,5500,'2024-01-10','PENDING'),(10,10,6000,'2024-01-11','PAID'),(11,11,5000,'2024-01-12','PAID'),(12,12,6500,'2024-01-13','PAID'),(13,13,5500,'2024-01-14','PENDING'),(14,14,6000,'2024-01-15','PAID'),(15,15,4500,'2024-01-16','PENDING');

SELECT * FROM Student WHERE department='Computer Science';
SELECT * FROM Course WHERE course_fee BETWEEN 5000 AND 7000;
SELECT * FROM Student WHERE student_name LIKE 'A%';
SELECT s.student_id,s.student_name,COUNT(DISTINCT e.course_id) AS course_count FROM Student s INNER JOIN Enrollment e ON e.student_id=s.student_id GROUP BY s.student_id,s.student_name HAVING COUNT(DISTINCT e.course_id)>1;
SELECT s.student_id,s.student_name,c.course_name FROM Student s LEFT JOIN Enrollment e ON e.student_id=s.student_id LEFT JOIN Course c ON c.course_id=e.course_id ORDER BY s.student_id;
SELECT s.student_name,c.course_name,e.enrollment_date,p.payment_status FROM Student s JOIN Enrollment e ON e.student_id=s.student_id JOIN Course c ON c.course_id=e.course_id LEFT JOIN Payment p ON p.enrollment_id=e.enrollment_id;
SELECT c.course_name,COUNT(e.enrollment_id) AS enrollment_count FROM Course c LEFT JOIN Enrollment e ON e.course_id=c.course_id GROUP BY c.course_id,c.course_name;
SELECT c.course_name,COUNT(e.enrollment_id) AS enrollment_count FROM Course c JOIN Enrollment e ON e.course_id=c.course_id GROUP BY c.course_id,c.course_name HAVING COUNT(e.enrollment_id)>3;
SELECT SUM(amount) AS total_paid FROM Payment WHERE payment_status='PAID';
CREATE OR REPLACE VIEW v_enrollment_payment AS SELECT s.student_name,c.course_name,e.enrollment_date,p.payment_status FROM Student s JOIN Enrollment e ON e.student_id=s.student_id JOIN Course c ON c.course_id=e.course_id LEFT JOIN Payment p ON p.enrollment_id=e.enrollment_id;
CREATE INDEX idx_enrollment_student ON Enrollment(student_id);
SELECT s.student_id,s.student_name FROM Student s JOIN Enrollment e ON e.student_id=s.student_id LEFT JOIN Payment p ON p.enrollment_id=e.enrollment_id WHERE p.payment_id IS NULL OR p.payment_status <> 'PAID';

START TRANSACTION;
UPDATE Payment SET payment_status='PAID' WHERE payment_id=2;
ROLLBACK;
START TRANSACTION;
UPDATE Payment SET payment_status='PAID' WHERE payment_id=6;
COMMIT;
