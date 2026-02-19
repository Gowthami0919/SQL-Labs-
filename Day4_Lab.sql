-- Day 4 - Lab
USE StudentManagementSystem;

-- Lab 1: Create BankAccount Table
CREATE TABLE BankAccount (
    account_id INT PRIMARY KEY,
    account_holder_name VARCHAR(100),
    account_balance DECIMAL(10,2));

-- Task 1: Insert Data into BankAccount
INSERT INTO BankAccount VALUES
(101, 'Ravi Kumar', 45000.00),
(102, 'Anita Sharma', 28000.00),
(103, 'Suresh Reddy', 60000.00);

-- Task 2: Retrieve account_holder_name and account_balance
SELECT account_holder_name, account_balance
FROM BankAccount;

-- Task 3: Retrieve accounts with balance > 30000
SELECT account_holder_name, account_balance
FROM BankAccount
WHERE account_balance > 30000;

-- Task 4: Update account_balance where account_id = 101
UPDATE BankAccount SET account_balance = 50000.00 WHERE account_id = 101;

-- ChatGPT Exercise
-- Creating new table for ChatGPT Exercise

CREATE TABLE Employees_Exercise (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    bonus DECIMAL(10,2));

-- Insert sample data
INSERT INTO Employees_Exercise VALUES
(1,'Ravi','Sales',60000,5000),
(2,'Anita','HR',45000,3000),
(3,'Suresh','Sales',52000,4000),
(4,'Meena','IT',70000,6000);

-- Scenario 1: Employees in Sales department with salary > 50000
SELECT * FROM Employees_Exercise WHERE department = 'Sales' AND salary > 50000;

-- Scenario 2: Delete resigned employee
DELETE FROM Employees_Exercise WHERE emp_id = 3;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    status VARCHAR(50));

INSERT INTO Orders VALUES
(101,'2021-12-01','Pending'),
(102,'2023-01-10','Completed'),
(103,'2021-10-15','Pending');

-- Scenario 3: Delete pending orders before 2022-01-01
DELETE FROM Orders WHERE order_date < '2022-01-01' AND status = 'Pending';

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50));

INSERT INTO Products VALUES
(1,'Old Phone','Discontinued'),
(2,'Laptop','Electronics'),
(3,'Old TV','Discontinued');

-- Scenario 4: Delete discontinued products
DELETE FROM Products WHERE category = 'Discontinued';

-- Scenario 5: Add 1000 bonus to Sales department employees
UPDATE Employees_Exercise SET bonus = bonus + 1000 WHERE department = 'Sales';

SHOW TABLES;
SELECT DATABASE();

SHOW TABLES;
SELECT * FROM BankAccount;
SELECT * FROM Employees_Exercise;
SELECT * FROM Orders;
SELECT * FROM Products;



