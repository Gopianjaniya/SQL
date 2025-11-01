CREATE DATABASE joins;
USE joins;
CREATE TABLE students (id INT PRIMARY KEY, name VARCHAR(50));
CREATE TABLE courses(courseId INT PRIMARY KEY,studentId  INT ,courseName VARCHAR(100));
INSERT INTO students(id,name) VALUES(1,"gopi"),(2,"sita"),(3,"ravi"),(4,"ram"),(5,"aman");
INSERT INTO courses(courseId,studentId,courseName)VALUES(101,1,'Java'),(102,2,'SQL'),(103,1,'React'),(104,3,'Js'),(105,6,'C++');
SELECT * FROM students;
SELECT * FROM courses;

-- INNER JOIN return only the records that have matching value in both table
SELECT students.name , courses.courseName FROM students INNER JOIN courses ON students.id = courses.studentId;
 
 -- LEFT JOIN return all row the left table and the match rows from in right table
SELECT students.name ,courses.courseName FROM students LEFT JOIN courses ON students.id = courses.studentId;

-- RIGHT JOIN return all rows the right table and match rows  from in left table
SELECT students.name ,courses.courseName FROM students RIGHT JOIN courses ON students.id = courses.studentId;

-- FULL JOIN MySQL[do not support] , so UNION return all rows when there is a match  in either left or right table ,if no match ,return NULL values
SELECT students.name , courses.courseName FROM students 
LEFT JOIN courses ON students.id = courses.studentId  
UNION 
SELECT students.name , courses.courseName FROM students 
RIGHT JOIN courses ON students.id = courses.studentId; 

-- CROSS JOIN 
select students.name ,courses.courseName from students CROSS JOIN courses;

-- table 3 for SELF JOIN
CREATE TABLE emptab (empId INT PRIMARY KEY,name  VARCHAR(50),managerId INT);
INSERT INTO emptab(empId,name,managerId) VALUES(1,'gopi',3),(2,'gopi',1),(3,'rani',NULL),(4,'minu',6),(5,'kaju',2),(6,'gopi',5);
UPDATE emptab SET managerId = 4 WHERE empId = 2;
SELECT * FROM emptab;

-- SELF JOIN 
SELECT e.name AS Emp_Name, m.name AS Manager_Name FROM emptab e LEFT JOIN emptab m ON e.empId = m.managerId;

