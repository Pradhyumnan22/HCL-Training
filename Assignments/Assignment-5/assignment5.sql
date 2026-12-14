DROP DATABASE IF EXISTS student_course_assignment;
CREATE DATABASE student_course_assignment;
USE student_course_assignment;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    age INT NOT NULL CHECK (age BETWEEN 16 AND 100)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    credits INT NOT NULL CHECK (credits BETWEEN 1 AND 6)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolled_on DATE NOT NULL,
    marks DECIMAL(5,2) CHECK (marks BETWEEN 0 AND 100),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(1,'Asha Rao','asha@example.com',21),(2,'Ravi Kumar','ravi@example.com',22),
(3,'Meera Shah','meera@example.com',20),(4,'Kiran Das','kiran@example.com',23),
(5,'Nila Roy','nila@example.com',21),(6,'Dev Singh','dev@example.com',24),
(7,'Ishaan Ali','ishaan@example.com',22),(8,'Tara Bose','tara@example.com',20),
(9,'Arun Nair','arun@example.com',23),(10,'Pooja Iyer','pooja@example.com',21);

INSERT INTO Course VALUES
(101,'Java Programming',4),(102,'Database Systems',4),(103,'Web Development',3),
(104,'Data Structures',4),(105,'Software Engineering',3);

INSERT INTO Enrollment VALUES
(1,1,101,'2026-07-01',82),(2,1,102,'2026-07-01',88),(3,2,101,'2026-07-02',47),
(4,2,104,'2026-07-02',76),(5,3,101,'2026-07-03',91),(6,3,103,'2026-07-03',84),
(7,4,102,'2026-07-04',55),(8,4,105,'2026-07-04',68),(9,5,103,'2026-07-05',38),
(10,5,104,'2026-07-05',72),(11,6,101,'2026-07-06',74),(12,7,102,'2026-07-06',49),
(13,8,103,'2026-07-07',68),(14,9,104,'2026-07-07',50),(15,10,105,'2026-07-08',96);

-- WHERE
SELECT * FROM Student WHERE age >= 22;
-- IN
SELECT * FROM Course WHERE course_id IN (101, 104);
-- BETWEEN
SELECT * FROM Enrollment WHERE marks BETWEEN 50 AND 80;
-- LIKE
SELECT * FROM Student WHERE student_name LIKE 'A%';
-- INNER JOIN: students enrolled in courses
SELECT s.student_name, c.course_name, e.marks
FROM Student s
INNER JOIN Enrollment e ON e.student_id = s.student_id
INNER JOIN Course c ON c.course_id = e.course_id
ORDER BY s.student_name;
-- LEFT JOIN: all students, including students with no enrollment
SELECT s.student_name, c.course_name, e.marks
FROM Student s
LEFT JOIN Enrollment e ON e.student_id = s.student_id
LEFT JOIN Course c ON c.course_id = e.course_id
ORDER BY s.student_id;
-- Course-wise report with GROUP BY, COUNT, AVG, and HAVING
SELECT c.course_name, COUNT(e.enrollment_id) AS enrolled_students,
       ROUND(AVG(e.marks), 2) AS average_marks
FROM Course c LEFT JOIN Enrollment e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.enrollment_id) >= 2
ORDER BY average_marks DESC;

-- Transaction test: this update is rolled back, so the original mark remains.
START TRANSACTION;
UPDATE Enrollment SET marks = 100 WHERE enrollment_id = 3;
SELECT enrollment_id, marks FROM Enrollment WHERE enrollment_id = 3;
ROLLBACK;
SELECT enrollment_id, marks FROM Enrollment WHERE enrollment_id = 3;

-- Transaction test: this valid update is committed.
START TRANSACTION;
UPDATE Enrollment SET marks = 50 WHERE enrollment_id = 3;
COMMIT;
