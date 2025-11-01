CREATE DATABASE Subqueries;
USE Subqueries;

CREATE TABLE students (id INT PRIMARY KEY,name VARCHAR(100),courseId INT,marks INT);
CREATE TABLE courses(courseId INT PRIMARY KEY ,courseName VARCHAR(100));

INSERT INTO students(id,name,courseId,marks) VALUES (1,'gopi',101,67),(2,'raj',102,66),(3,'ninu',103,55),(4,'tilu',104,77),(5,'haryy',102,99);
INSERT INTO courses(courseId,courseName) VALUES(101,'Maths'),(102,'Bio'),(103,'Chemisrty'),(104,'Science'),(105,'Physics');

 SELECT * FROM students;
 SELECT * FROM courses;
 
 -- SELECT inside other SELECT query
 SELECT name ,(SELECT courseName FROM courses WHERE students.courseId = courses.courseId) AS sub FROM students;
 
 -- WHERE used to ,Used to filter data based on results from another query.
 SELECT name ,marks FROM students WHERE courseId = (SELECT courseId FROM courses WHERE courseName = 'Bio');
 
 -- FROM ,A subquery in the FROM clause acts like a temporary table (derived table).
 SELECT name,AVG(marks) AS avgMarks FROM (SELECT * FROM students WHERE marks > 55) AS hightMarks GROUP BY name;
 
 -- EXISTS checks whether a subquery returns any result.
 SELECT courseName FROM courses WHERE EXISTS (SELECT 1 FROM students WHERE students.courseId = courses.courseId);
 
-- NOT EXISTS checks if a subquery returns no result.
 SELECT courseName FROM courses WHERE NOT EXISTS (SELECT 1 FROM students WHERE students.courseId = courses.courseId);
 