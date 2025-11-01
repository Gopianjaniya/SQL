CREATE DATABASE filterSort;
USE filterSort;
CREATE TABLE fi_so(id INT PRIMARY KEY ,name VARCHAR(100),city VARCHAR(100));
-- new age column add and data add
ALTER TABLE fi_so ADD age INT;
UPDATE fi_so SET age = 22 WHERE id = 1;
UPDATE fi_so SET age = 23 WHERE id = 2;
UPDATE fi_so SET age = 34 WHERE id = 3;
   
INSERT INTO fi_so(id,name,city) VALUES(1,"A","indore"),(2,"B","sanawad"),(3,"C","bhopal");

-- Comparison Operators
SELECT*FROM fi_so WHERE  city = "indore"; -- city name is gives ,when WHERE condition (indore) is match 
SELECT*FROM fi_so WHERE  age > 22; -- conditions
SELECT*FROM fi_so WHERE  id < 2;
SELECT*FROM fi_so WHERE  age = 23;
SELECT*FROM fi_so WHERE  age <= 23;
SELECT*FROM fi_so WHERE  age >= 23;
SELECT*FROM fi_so WHERE  age <> 23;

-- Logical Operators
SELECT*FROM fi_so WHERE  age = "23" && name = "B";
SELECT*FROM fi_so WHERE  age = "23" || name = "D"; -- if one value is true from both , so that true value is gives and both are true ,so that both give
SELECT*FROM fi_so WHERE  NOT city = "bhopal";

-- BETWEEN Operator 
SELECT*FROM fi_so WHERE age BETWEEN 22 AND 30; -- between is used to ,between two value takes from values

-- IN Operator
SELECT*FROM fi_so WHERE id IN (1,3);

-- LIKE Operator (Pattern Matching)
SELECT*FROM fi_so WHERE city LIKE "i%"; -- gives name ,when name start from i "indore" 
SELECT*FROM fi_so WHERE city LIKE "%d"; -- gives name, when name of end d "sanawad"
-- SELECT*FROM fi_so WHERE city LIKE "d_"; 

INSERT INTO fi_so VALUES(5,null,"ujjain",45);
-- IS NULL Operator
SELECT*FROM fi_so WHERE name IS NULL;  -- which name is empty ,it will give row

-- ORDER BY (Sorting Data)
SELECT * FROM fi_so ORDER BY city ASC;  -- ascending order (default)
SELECT * FROM fi_so ORDER BY id DESC;  -- descending order 

-- LIMIT / TOP (Restrict Results) [The TOP keyword is not supported in MySQL. It is used only in MS SQL Server (Microsoft SQL).]
SELECT * FROM fi_so LIMIT 2;
-- SELECT TOP 2 * FROM fi_so;

