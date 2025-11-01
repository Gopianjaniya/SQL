CREATE DATABASE schollar;
DROP DATABASE schollar;
USE schollar;
CREATE TABLE schollartab (name VARCHAR(50),city VARCHAR(50),schollarship INT);
INSERT INTO schollartab(name,city,schollarship) VALUES('A','indore',23000),
('B','indore',20000),('C','sanawad',43000),('D','ujjain',21000),('E','sanawad',15000);
SELECT * FROM schollartab;

-- GROUP BY same type ya name wale ko ek krna with aggregate fun used and unka group banana
SELECT city , SUM(schollarship) AS totalAmount FROM schollartab GROUP BY city; 
-- HAVING ek WHERE jesa hota hejo GROUP BY ke bad lagata he with condition 
SELECT city , SUM(schollarship) AS totalAmount FROM schollartab GROUP BY city HAVING SUM(schollarship)>50000;