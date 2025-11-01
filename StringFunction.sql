CREATE DATABASE strFun;
USE strFun;
CREATE TABLE strTab(id INT PRIMARY KEY,name VARCHAR(50),city VARCHAR(50));
INSERT INTO strTab(id ,name,city) VALUES (1,"gopi","indore"),(2,"ninu","bhopal");
INSERT INTO strTab VALUES(3,"mahakal","ujjain");
INSERT INTO strTab VALUES(4,"...mahakali","ujjain");
SELECT * FROM strTab;

-- CONCAT() used to , two or more str are join
SELECT CONCAT(name,' - ',city) AS fullName FROM strTab;

--  UPPER / LOWER 
SELECT UPPER(CONCAT(name,' - ',city)) AS upperNameWithConcat,LOWER(name) AS lowerName FROM strTab;

-- SUBSTRING() [SELECT SUBSTRING(string, start_position, length);]
SELECT SUBSTRING(name,1,1) AS shortName FROM strTab;
SELECT SUBSTRING(UPPER(name),1,1) AS shortName FROM strTab;

-- length() 
SELECT LENGTH(name) AS nameLength FROM strTab;

-- trim() used to , remove extra space from start and end
SELECT TRIM('.' FROM  name) AS cleanName FROM strTab; 