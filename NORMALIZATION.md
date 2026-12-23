# DBMS Assignment 2 — normalization (UNF → 1NF → 2NF → 3NF → BCNF)

The course wants this handwritten and scanned. This is the worked reasoning to
copy out; the final tables are what `schema.sql` already implements.

We start from one messy "enrolment sheet" and normalise it.

## UNF (unnormalised) — one wide table with repeating groups
```
EnrolSheet(StudentID, Name, DOB, Email, Phone,
           {CourseID, CourseName, Credits, DepartmentID, DepartmentName, Location,
            EnrollmentDate, FacultyName})
```
The `{ ... }` is a repeating group: one student row holds many courses. That is
the UNF problem.

## 1NF — remove repeating groups (every cell atomic, one value)
Split so each row is one student-course fact:
```
R1(StudentID, Name, DOB, Email, Phone,
   CourseID, CourseName, Credits, DepartmentID, DepartmentName, Location,
   EnrollmentDate)
```
Key: (StudentID, CourseID). Now atomic, but hugely redundant (a student's name
repeats on every course they take; a department's name repeats on every course).

**Functional dependencies**
```
StudentID            -> Name, DOB, Email, Phone
CourseID             -> CourseName, Credits, DepartmentID
DepartmentID         -> DepartmentName, Location
(StudentID,CourseID) -> EnrollmentDate
```

## 2NF — remove partial dependencies (on part of a composite key)
The key is (StudentID, CourseID). `Name...` depends on StudentID alone and
`CourseName...` on CourseID alone — partial dependencies. Split them out:
```
Student(StudentID, Name, DOB, Email, Phone)
Course_wide(CourseID, CourseName, Credits, DepartmentID, DepartmentName, Location)
Enrollment(StudentID, CourseID, EnrollmentDate)   -- EnrollmentDate needs the whole key
```
No non-key attribute now depends on only part of a key.

## 3NF — remove transitive dependencies (non-key → non-key)
In `Course_wide`, `DepartmentID -> DepartmentName, Location` is a transitive
dependency (CourseID → DepartmentID → DepartmentName). Pull the department out:
```
Course(CourseID, CourseName, Credits, DepartmentID)
Department(DepartmentID, DepartmentName, Location)
```
Every non-key attribute now depends on the key, the whole key, and nothing but
the key.

## BCNF — every determinant is a candidate key
Check each table: in Student, Course, Department, Enrollment the only determinant
is the primary key, so each is already in BCNF. (BCNF only bites when a non-key
attribute determines part of a key, which does not happen here.)

## Final tables (this is what schema.sql builds)
```
Department(DepartmentID PK, DepartmentName, Location)
Student(StudentID PK, Name, DOB, Email, Phone)
Faculty(FacultyID PK, Name, Email, DepartmentID FK->Department)
Course(CourseID PK, CourseName, DepartmentID FK->Department, Credits)
Classroom(ClassroomID PK, ClassroomName, Building, Capacity)
Enrollment(EnrollmentID PK, StudentID FK->Student, CourseID FK->Course, EnrollmentDate)
Teaches(FacultyID FK, CourseID FK, PK(FacultyID,CourseID))
CourseSchedule(CourseID FK, ClassroomID FK, PK(CourseID,ClassroomID))
```

**Why it matters:** after normalisation, a student's email lives in exactly one
row. Change it once and it is correct everywhere — no update anomalies, no
half-updated duplicates.
