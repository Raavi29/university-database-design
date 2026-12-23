-- DBMS Assignment 5: Oracle SQL — functions, subqueries, DDL/DML (UDS schema).
-- Part 1: single-row, date/numeric, nested, conversion functions
SELECT Name, LENGTH(Name) AS name_len FROM Student;
SELECT UPPER(Name) AS upper_name FROM Student;
SELECT LOWER(CourseName) AS lower_course FROM Course;
SELECT TRIM(Name) AS trimmed FROM Student;
SELECT SUBSTR(CourseName,1,3) AS first3 FROM Course;
SELECT SYSDATE FROM dual;
SELECT TO_DATE('10-May-2003','DD-Mon-YYYY') AS a_date FROM dual;
SELECT CourseName, ROUND(Credits*1.5, 2) AS rounded_units FROM Course;
SELECT LENGTH(UPPER(Name)) AS len_of_upper FROM Student;            -- nested
SELECT TO_CHAR(Credits) || ' credits' AS credit_label FROM Course;  -- conversion
SELECT Name, NVL(Email,'Not Available') AS email_or_default FROM Student;
SELECT CourseName, NULLIF(Credits,0) AS credits_or_null FROM Course; -- avoid /0
SELECT Name, COALESCE(Email,'no-email') AS best_contact FROM Student;
-- Part 2: subqueries
SELECT Name FROM Student WHERE StudentID =
   (SELECT StudentID FROM Enrollment WHERE CourseID=1001 AND ROWNUM=1);
SELECT Name FROM Student WHERE StudentID IN
   (SELECT StudentID FROM Enrollment WHERE CourseID IN (1001,1002,1003));
-- Part 3: DDL & DML
-- TRUNCATE TABLE Student;              -- empties the table (keeps structure)
-- DROP TABLE Student;                  -- removes the table
-- (recreate with the Student block from schema.sql)
ALTER TABLE Student ADD (City VARCHAR(50), State VARCHAR(50));
-- RENAME Student TO Stud_details;  RENAME Stud_details TO Student;   (Oracle)
UPDATE Student SET City='Delhi' WHERE StudentID=101;
INSERT INTO Student VALUES (105,'Esha Jain',TO_DATE('01-Jan-2004','DD-Mon-YYYY'),'esha@uni.edu','9990005',NULL,NULL);
DELETE FROM Student WHERE StudentID=105;
