CREATE DATABASE SetOpration;
USE SetOpration;
 

CREATE TABLE class6(name VARCHAR(100));
CREATE TABLE class7(name VARCHAR(100));

INSERT INTO class6(name)VALUES('vikash') , ('ninu'),('harry'),('gopi'),('milan'),('hari');
INSERT INTO class7(name)VALUES('gopi'),('ram'),('milan'),('krishna'),('hari');

SELECT * FROM class6; 
SELECT * FROM class7; 

-- UNION remove duplicate
SELECT * FROM class6
UNION
SELECT * FROM class7;

-- UNION ALL include duplicate
SELECT * FROM class6
UNION ALL
SELECT * FROM class7;

-- INTERSECT   do not support in MySQL
-- select * from class6 intersect select * from class7;

SELECT name FROM class6
WHERE name IN (SELECT name FROM class7);

-- MINUS  do not support in MySQL
-- select * from class6
-- minus
-- select * from class7;

SELECT name FROM class6
WHERE name NOT IN (SELECT name FROM class7);


