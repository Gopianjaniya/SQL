CREATE DATABASE datefun;
DROP DATABASE datefun;
USE datefun;
CREATE TABLE emptab(empId INT , empName VARCHAR(50),joinDate DATE, promotionDate DATE);
INSERT INTO emptab(empId,empName,joinDate,promotionDate)VALUES(1, 'Gopi', '2021-04-15', '2023-05-10'),
(2, 'Lal', '2022-07-01', '2024-01-20'),
(3, 'Ravi', '2020-11-10', '2021-11-10'),
(4, 'Sita', '2019-01-05', '2023-03-25');
SELECT * FROM emptab;

-- NOW() gives a current time & date 
SELECT NOW();

-- CURRENT_DATE() gives a current date only
SELECT CURRENT_DATE();

-- DATE_ADD(date, INTERVAL value UNIT) 
SELECT DATE_ADD(CURRENT_DATE(),INTERVAL 12 DAY) AS addedDate , DATE_SUB('2021-10-29',INTERVAL 19 DAY) AS subDate;

-- SELECT DATEDIFF(date1, date2);
SELECT DATEDIFF('2023-12-21','2023-11-21') AS differenceDay;

-- SELCT YEAR(),MONTH(),DAY() 
SELECT YEAR('2023-11-21') AS year, MONTH('2023-11-21') AS month,DAY('2023-11-21') AS day;


ALTER TABLE emptab ADD PRIMARY KEY (empId);
ALTER TABLE emptab ADD daysBetween INT;
UPDATE  emptab SET daysBetween = DATEDIFF(CURRENT_DATE(),joinDate) WHERE empId = 1;
UPDATE  emptab SET daysBetween = DATEDIFF(CURRENT_DATE(),joinDate) WHERE empId = 2;
UPDATE  emptab SET daysBetween = DATEDIFF(CURRENT_DATE(),joinDate) WHERE empId = 3;
UPDATE  emptab SET daysBetween = DATEDIFF(CURRENT_DATE(),joinDate) WHERE empId = 4;
SELECT * FROM emptab; 
