CREATE DATABASE aggreDB;
USE aggreDB;
CREATE TABLE aggreTab(roll INT PRIMARY KEY,name VARCHAR(100),age INT ,marks INT);
INSERT INTO aggreTab(roll,name,age,marks) VALUES(101,"A",12,66),(102,"B",22,69),(103,"C",52,96),(104,"D",33,86);
SELECT * FROM aggreTab;

-- COUNT used to , counts row in table
SELECT COUNT(*) FROM aggreTab;

-- SUM() used to , the sum of numeric column in table
SELECT SUM(marks) FROM aggreTab;

-- SUM() used to , the sum of numeric column in table-- 
SELECT SUM(marks) AS total_marks FROM aggreTab;   -- AS is used to , in table print given name(total_marks)

 -- AVG() used to , the average of numeric column in table
SELECT AVG(marks) AS osat_marks FROM aggreTab;

-- MIN() used to , the minimum  number in a column 
SELECT MIN(marks) AS minimum_no FROM aggreTab;

-- MAX() used to , the maximum  number in a column 
SELECT MAX(marks) AS maximum_no FROM aggreTab;

-- all aggregate function together used 
SELECT COUNT(*) AS total_stu,
       SUM(marks) AS total_marks,
       AVG(marks) AS average_marks,
       MIN(marks) AS minimum_marks,
       MAX(marks) AS max_marks FROM aggreTab;