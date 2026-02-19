-- LAB 1
USE StudentManagementSystem;

-- Task 1: Update Student email
UPDATE Student
SET Email = 'jane_Smith@example.com'
WHERE FirstName = 'Jane'
  AND LastName = 'Smith';

-- Task 1: Update Instructor email
UPDATE Instructor
SET Email = 'rogerwhite@example.com'
WHERE FirstName = 'Roger'
  AND LastName = 'White';

-- Task 2: Delete Student with last name Smith
DELETE FROM Student
WHERE LastName = 'Smith';

-- Task 3: Students whose name starts with J
SELECT * FROM Student WHERE FirstName LIKE 'J%';


-- Lab 2 : Database Schema
-- Task 1: Create Employee table
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age INT,
    email VARCHAR(100) );

-- Task 1: Insert data
INSERT INTO Employee (emp_id, first_name, last_name, age, email)
VALUES
(1, 'Amit', 'Kumar', 28, 'amit@gmail.com'),
(2, 'Neha', 'Sharma', 35, 'neha@gmail.com'),
(3, 'Ravi', 'Verma', 42, 'ravi@gmail.com'),
(4, 'Pooja', 'Singh', 24, 'pooja@gmail.com');

-- Task 2: Retrieve names
SELECT first_name, last_name FROM Employee;

-- Task 3: Employees older than 30
SELECT first_name, last_name, age
FROM Employee
WHERE age > 30;

-- Task 4: Increase age by 1
UPDATE Employee
SET age = age + 1
WHERE age > 25;


-- ChatGPT Exercise: Increase salary by 10% for Managers
ALTER TABLE Employee
ADD job_title VARCHAR(50),
ADD salary DECIMAL(10,2);

UPDATE Employee
SET salary = salary * 1.10
WHERE job_title = 'Manager';


-- Check all records in Student table
SELECT * FROM Student;

-- Check all records in Instructor table
SELECT * FROM Instructor;

-- Check all records in Course table
SELECT * FROM Course;

-- Check all records in Enrollment table
SELECT * FROM Enrollment;

-- Check all records in Score table
SELECT * FROM Score;

-- Check all records in Feedback table
SELECT * FROM Feedback;

-- Check all records in Employee table
SELECT * FROM Employee;


