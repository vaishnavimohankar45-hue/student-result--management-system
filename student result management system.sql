CREATE DATABASE result_db;
USE result_db;

CREATE TABLE Students (
student_id INT PRIMARY KEY,
name VARCHAR(50),
course VARCHAR(50)
);

CREATE TABLE Subjects (
subject_id INT PRIMARY KEY,
subject_name VARCHAR(50)
);

CREATE TABLE Results (
result_id INT PRIMARY KEY,
student_id INT,
subject_id INT,
marks INT,
FOREIGN KEY (student_id) REFERENCES Students(student_id),
FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);

INSERT INTO Students VALUES
(1, 'Amit', 'BSc'),
(2, 'Neha', 'BCA'),
(3, 'Rahul', 'MCA'),
(4, 'Pooja', 'BSc'),
(5, 'Karan', 'BCA');

INSERT INTO Subjects VALUES
(101, 'DBMS'),
(102, 'JAVA'),
(103, 'C Programming');

INSERT INTO Results VALUES
(1,1,101,78),
(2,2,102,85),
(3,3,103,90),
(4,4,101,88),
(5,5,102,89);

SELECT * FROM Students;
SELECT * FROM Subjects;
SELECT * FROM Results;

SELECT s.name,
sub.subject_name,
r.marks
FROM Results r 
JOIN Students s ON r.student_id = s.student_id
JOIN Subjects sub ON r.subject_id = sub.subject_id;