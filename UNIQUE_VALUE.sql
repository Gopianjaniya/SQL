-- CREATE DATABASE uniq;
-- DROP DATABASE uniq;
-- USE uniq;
-- -- CREATE TABLE uniTab(name VARCHAR(20) ,id INT,age INT UNIQUE); -- age always unique 
-- CREATE TABLE uniTab(name VARCHAR(20) ,id INT,age INT);
-- INSERT INTO uniTab(name ,id,age) VALUES("kul","1","22"),("kalul","2","22");  
--  
-- SELECT * FROM uniTab;
-- ---------------------------------------------------------------------------

 
CREATE DATABASE defaultSet;
DROP DATABASE defaultSet;
USE defaultSet;
 
-- CREATE TABLE Tab(name VARCHAR(20) ,id INT PRIMARY KEY,age INT DEFAULT 1,city VARCHAR(100) DEFAULT "SANWAD"); 
CREATE TABLE Tab(name VARCHAR(20) ,id INT PRIMARY KEY,age INT DEFAULT 1,city VARCHAR(100));
ALTER TABLE Tab ALTER city SET DEFAULT "MP"; -- you can do too this used with 'ALTER TABLE'
 
INSERT INTO Tab(name ,id,age,city) VALUES("kul","1","22","indore"); 
INSERT INTO Tab(name ,id,age) VALUES("kul","2","22"); 
ALTER TABLE Tab ALTER city DROP DEFAULT;
-- INSERT INTO Tab(name ,id,age) VALUES("kuleep","3","23"); -- you can not do this ,because default city is droped
 

SELECT * FROM Tab;