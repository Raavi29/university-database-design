-- DBMS Assignment 2: University Database System (UDS) relational schema + data.
-- Written portably; runs on Oracle, MySQL and (via verify.py) SQLite.

CREATE TABLE Department (
    DepartmentID   INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL,
    Location       VARCHAR(100)
);
CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    Name      VARCHAR(100) NOT NULL,
    DOB       DATE,
    Email     VARCHAR(120),
    Phone     VARCHAR(20)
);
CREATE TABLE Faculty (
    FacultyID    INT PRIMARY KEY,
    Name         VARCHAR(100) NOT NULL,
    Email        VARCHAR(120),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);
CREATE TABLE Course (
    CourseID     INT PRIMARY KEY,
    CourseName   VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits      INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);
CREATE TABLE Classroom (
    ClassroomID   INT PRIMARY KEY,
    ClassroomName VARCHAR(50),
    Building      VARCHAR(50),
    Capacity      INT
);
CREATE TABLE Enrollment (
    EnrollmentID   INT PRIMARY KEY,
    StudentID      INT,
    CourseID       INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID)  REFERENCES Course(CourseID)
);
-- many-to-many Faculty<->Course
CREATE TABLE Teaches (
    FacultyID INT,
    CourseID  INT,
    PRIMARY KEY (FacultyID, CourseID),
    FOREIGN KEY (FacultyID) REFERENCES Faculty(FacultyID),
    FOREIGN KEY (CourseID)  REFERENCES Course(CourseID)
);
-- many-to-many Classroom<->Course
CREATE TABLE CourseSchedule (
    CourseID    INT,
    ClassroomID INT,
    PRIMARY KEY (CourseID, ClassroomID),
    FOREIGN KEY (CourseID)    REFERENCES Course(CourseID),
    FOREIGN KEY (ClassroomID) REFERENCES Classroom(ClassroomID)
);

INSERT INTO Department VALUES (1,'Computer Science','Block A'),(2,'Mathematics','Block B'),(3,'Physics','Block C');
INSERT INTO Student VALUES
(101,'Asha Rao','2003-05-10','asha@uni.edu','9990001'),
(102,'Bhavin Shah','2002-11-02','bhavin@uni.edu','9990002'),
(103,'Chitra Nair','2003-01-20',NULL,'9990003'),
(104,'Dev Patel','2004-07-15','dev@uni.edu','9990004');
INSERT INTO Faculty VALUES
(11,'Dr. Smith','smith@uni.edu',1),
(12,'Dr. Iyer','iyer@uni.edu',2),
(13,'Dr. Khan','khan@uni.edu',1);
INSERT INTO Course VALUES
(1001,'Database Systems',1,4),
(1002,'Algorithms',1,3),
(1003,'Linear Algebra',2,4),
(1004,'Quantum Mechanics',3,3);
INSERT INTO Classroom VALUES
(201,'A-101','Block A',60),(202,'B-201','Block B',40);
INSERT INTO Enrollment VALUES
(5001,101,1001,'2025-07-01'),
(5002,102,1001,'2025-07-01'),
(5003,101,1002,'2025-07-02'),
(5004,103,1003,'2025-07-03');
INSERT INTO Teaches VALUES (11,1001),(13,1002),(12,1003),(11,1004);
INSERT INTO CourseSchedule VALUES (1001,201),(1002,201),(1003,202);
