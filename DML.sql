CREATE DATABASE dml;
DROP DATABASE dml;
USE dml;
CREATE TABLE dmlT(id INT ,name VARCHAR(50),city VARCHAR(100));

INSERT INTO dmlT(id,name,city) VALUES (1,"A","indore");
INSERT INTO dmlT(id,name,city) VALUES (2,"B","bhopal");
INSERT INTO dmlT(id,name,city) VALUES (3,"C","khargone");

-- update data
-- add PRIMARY KEY 
ALTER TABLE dmlT ADD PRIMARY KEY(ID);
UPDATE dmlT SET city ="Sanawad" WHERE id = 3;  -- 
-- UPDATE dmlT SET city ="Sanawad" WHERE name = "c"; -- not run ,take a error beacuse the WHERE condition(name) is not PRIMART KEY or UNIQUE 

-- delete data
-- add UNIQUE 
ALTER TABLE dmlT ADD UNIQUE (name);
DELETE FROM dmlT WHERE name="B";
DELETE FROM dmlT WHERE id=1;

INSERT INTO dmlT VALUES(4,"D","ujjain");
INSERT INTO dmlT VALUES(5,"E","ujjain");

SELECT DISTINCT city FROM dmlT; -- SELECT DISTINCT give a unique value do not duplicate value
SELECT * FROM dmlT;