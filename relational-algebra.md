# DBMS Assignment 3 — relational algebra operations (with SQL equivalents)

All queries run on the UDS schema in `schema.sql`. Each shows the relational
algebra, a plain-language note, and the SQL you can run to see it.

## Part 1 — core operations

**Select σ** — pick rows by a condition.
`σ_{CourseName='Database Systems'}(Course)`
```sql
SELECT * FROM Course WHERE CourseName = 'Database Systems';
```

**Project π** — pick columns.
`π_{Name, Email}(Faculty)`
```sql
SELECT Name, Email FROM Faculty;
```

**Rename ρ** — rename a relation.
`ρ_{Professors}(Faculty)`  (and back)
```sql
ALTER TABLE Faculty RENAME TO Professors;
ALTER TABLE Professors RENAME TO Faculty;
```

**Union ∪** — combine two union-compatible relations, distinct rows.
`π_{Email}(Student) ∪ π_{Email}(Faculty)`
```sql
SELECT Email FROM Student WHERE Email IS NOT NULL
UNION
SELECT Email FROM Faculty WHERE Email IS NOT NULL;
```

**Intersection ∩** — rows common to both.
Faculty who teach 'Database Systems':
```sql
SELECT f.FacultyID, f.Name FROM Faculty f
JOIN Teaches t ON f.FacultyID = t.FacultyID
JOIN Course c ON t.CourseID = c.CourseID
WHERE c.CourseName = 'Database Systems';   -- INTERSECT form in Oracle if two selects
```

**Set difference −** — rows in one relation, not the other.
Students not enrolled in 'Database Systems':
```sql
SELECT StudentID FROM Student
EXCEPT                       -- Oracle: MINUS
SELECT e.StudentID FROM Enrollment e
JOIN Course c ON e.CourseID = c.CourseID
WHERE c.CourseName = 'Database Systems';
```

**Cartesian product ×** — every combination.
`Faculty × Course`
```sql
SELECT * FROM Faculty CROSS JOIN Course;
```

**Join ⋈** — combine related tuples on a common attribute.
Students with the courses they take:
```sql
SELECT s.Name, c.CourseName
FROM Student s
JOIN Enrollment e ON s.StudentID = e.StudentID
JOIN Course c ON e.CourseID = c.CourseID;
```

## Part 2 — complex queries

Students in courses taught by "Dr. Smith":
`π_{Name}(Student ⋈ Enrollment ⋈ (σ_{Name='Dr. Smith'}(Faculty) ⋈ Teaches))`
```sql
SELECT DISTINCT s.Name
FROM Student s
JOIN Enrollment e ON s.StudentID = e.StudentID
JOIN Teaches t ON e.CourseID = t.CourseID
JOIN Faculty f ON t.FacultyID = f.FacultyID
WHERE f.Name = 'Dr. Smith';
```

Faculty who teach courses in the "Computer Science" department:
```sql
SELECT DISTINCT f.Name
FROM Faculty f
JOIN Teaches t ON f.FacultyID = t.FacultyID
JOIN Course c ON t.CourseID = c.CourseID
JOIN Department d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';
```
