-- DBMS Assignment 4: Oracle SQL — queries, filtering, joins (UDS schema).
-- Part 1: basics
SELECT * FROM Student;
SELECT Name AS student_name, Email AS contact FROM Student;        -- aliases
SELECT DISTINCT StudentID FROM Enrollment;                          -- distinct
SELECT Name || ' (' || Email || ')' AS labelled FROM Faculty;       -- concat (Oracle ||)
SELECT CourseName, Credits, Credits * 10 AS fee_units FROM Course;  -- arithmetic
-- Part 2: filtering
SELECT * FROM Course WHERE DepartmentID = 1;                        -- CS dept
SELECT * FROM Student WHERE Name LIKE 'A%';                         -- names starting A
SELECT * FROM Student WHERE Email IS NULL;                          -- missing email
SELECT * FROM Course WHERE Credits BETWEEN 3 AND 4;
SELECT * FROM Course WHERE DepartmentID IN (1,2);
SELECT * FROM Course WHERE DepartmentID = 1 AND Credits > 3;        -- logical AND
-- Part 3: sorting & grouping
SELECT * FROM Student ORDER BY Name ASC;
SELECT * FROM Student ORDER BY StudentID DESC;
SELECT DepartmentID, COUNT(*) AS course_count, SUM(Credits) AS total_credits
FROM Course GROUP BY DepartmentID HAVING SUM(Credits) > 3;
SELECT DepartmentID, AVG(Credits) AS avg_credits, MAX(Credits) AS mx, MIN(Credits) AS mn
FROM Course GROUP BY DepartmentID;
-- Part 4: joins
SELECT s.Name, c.CourseName
FROM Student s INNER JOIN Enrollment e ON s.StudentID=e.StudentID
JOIN Course c ON e.CourseID=c.CourseID;
SELECT s.Name, c.CourseName                                         -- LEFT: all students
FROM Student s LEFT JOIN Enrollment e ON s.StudentID=e.StudentID
LEFT JOIN Course c ON e.CourseID=c.CourseID;
SELECT a.Name AS student_a, b.Name AS student_b                     -- self join: same course
FROM Enrollment e1 JOIN Enrollment e2 ON e1.CourseID=e2.CourseID AND e1.StudentID<e2.StudentID
JOIN Student a ON e1.StudentID=a.StudentID
JOIN Student b ON e2.StudentID=b.StudentID;
SELECT s.Name, c.CourseName FROM Student s CROSS JOIN Course c;     -- cross join
