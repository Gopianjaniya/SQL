CREATE DATABASE employee;
USE employee;
-- table 1 
CREATE TABLE emp(empId INT PRIMARY KEY,empName VARCHAR(30),empAge INT);
INSERT INTO emp(empId,empName,empAge) VALUES(1,"emp1",22),(2,"emp1",23);

 -- table 2
 CREATE TABLE emp2(empFeild VARCHAR(20),empWork VARCHAR(30),empId INT,
 FOREIGN KEY (empId) REFERENCES emp(empId));
 INSERT INTO emp2(empFeild,empWork,empId) VALUES ("F_name","work",1);
 
 
SELECT * FROM emp;
SELECT * FROM emp2;
