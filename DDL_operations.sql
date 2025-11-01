CREATE DATABASE t1;
DROP DATABASE t1; 
USE t1;
-- table 1
CREATE  TABLE stu(id INT PRIMARY KEY, name VARCHAR(100) ,age INT );
-- CREATE  TABLE stu(id INT PRIMARY KEY, name VARCHAR(100) ,age INT NOT NULL);  -- column cannotchave empty or null 
-- INSERT INTO stu(id,name,age)
-- VALUES(1,"gopi",21),(2,"lal",23),(3,"lal",null);

INSERT INTO stu(id,name,age)
VALUES(1,"gopi",21),(2,"lal",23),(3,"lal",22);

 -- table 2 
 DROP TABLE stu;
 CREATE TABLE stu2 (course_id INT PRIMARY KEY,grade CHAR,fatherName VARCHAR(20),id INT,
 FOREIGN KEY (id) REFERENCES stu(id));
 INSERT INTO stu2(course_id,grade,fatherName,id)
 VALUES(101,'A',"mihan",1);
 
-- ALTER TABLE stu ADD phone VARCHAR(15);
-- ALTER TABLE stu DROP COLUMN phone;
-- ALTER TABLE stu MODIFY age  SMALLINT;
-- TRUNCATE TABLE  stu;   -- all delete data without column
SELECT * FROM stu;
SELECT * FROM stu2;  
 

 	
 