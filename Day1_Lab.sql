CREATE DATABASE StudentManagementSystem;
USE StudentManagementSystem;
CREATE TABLE Student (
StudentID INT PRIMARY KEY,
FirstName VARCHAR(50),
LastName VARCHAR(50),
DateOfBirth DATE,
Gender VARCHAR(10),
Email VARCHAR(100),
Phone VARCHAR(15)
);
CREATE TABLE Course (
CourseID INT PRIMARY KEY,
CourseTitle VARCHAR(100),
Credits INT
);
CREATE TABLE Instructor (
InstructorID INT PRIMARY KEY,
FirstName VARCHAR(50),
LastName VARCHAR(50),
Email VARCHAR(100)
);
CREATE TABLE Enrollment (
EnrollmentID INT PRIMARY KEY,
EnrollmentDate DATE,
StudentID INT,
CourseID INT,
InstructorID INT,
FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);
CREATE TABLE Score (
ScoreID INT PRIMARY KEY,
CourseID INT,
StudentID INT,
DateOfExam DATE,
CreditObtained INT,
FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
FOREIGN KEY (StudentID) REFERENCES Student(StudentID));
CREATE TABLE Feedback (
FeedbackID INT PRIMARY KEY,
StudentID INT,
Date DATE,
InstructorName VARCHAR(100),
Feedback TEXT,
FOREIGN KEY (StudentID) REFERENCES Student(StudentID));

-- Day 1 ChatGPT Exercise
-- Emergency Contact Database Design

CREATE DATABASE EmployeeEmergencyDB;
USE EmployeeEmergencyDB;

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Department VARCHAR(50),
    Email VARCHAR(100),
    PhoneNumber VARCHAR(15)
);

CREATE TABLE EmergencyContact (
    ContactID INT PRIMARY KEY,
    EmployeeID INT,
    ContactName VARCHAR(100),
    Relationship VARCHAR(50),
    ContactPhone VARCHAR(15),
    Address VARCHAR(200),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);




SHOW DATABASES;
USE EmployeeEmergencyDB;
SHOW TABLES;
DESCRIBE Employee;
