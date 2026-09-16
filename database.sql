-- New Database
DROP DATABASE IF EXISTS Company;
CREATE DATABASE Company;

-- Use Database
USE Company ;


-- Students
CREATE TABLE Employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    age INT,
   address VARCHAR(255)    
);


INSERT INTO Employees (full_name,email,age,address)
VALUES ("Renuka Benkalkar", "ben@gmail.com", 23, "24 Linton Avenue,London"); 
   