CREATE DATABASE company_view;
USE company_view;

CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  emp_name VARCHAR(50),
  dept VARCHAR(30),
  salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Gopi', 'IT', 55000),
(2, 'Lal', 'HR', 48000),
(3, 'Ravi', 'Finance', 60000),
(4, 'Sita', 'IT', 52000);
