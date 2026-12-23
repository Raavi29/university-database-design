# DBMS Assignment 1 — ER model of the University Database System (UDS)

The ER diagram below renders on GitHub (Mermaid). The course also wants it as an
image — open this in any Mermaid viewer (or draw.io / Lucidchart) and export a PNG
for the submission zip.

```mermaid
erDiagram
    DEPARTMENT ||--o{ FACULTY : "employs"
    DEPARTMENT ||--o{ COURSE : "offers"
    STUDENT ||--o{ ENROLLMENT : "makes"
    COURSE ||--o{ ENROLLMENT : "has"
    FACULTY }o--o{ COURSE : "teaches"
    CLASSROOM }o--o{ COURSE : "hosts"

    DEPARTMENT {
        int DepartmentID PK
        string DepartmentName
        string Location
    }
    STUDENT {
        int StudentID PK
        string Name
        date DOB
        string Email
        string Phone
    }
    FACULTY {
        int FacultyID PK
        string Name
        string Email
        int DepartmentID FK
    }
    COURSE {
        int CourseID PK
        string CourseName
        int DepartmentID FK
        int Credits
    }
    CLASSROOM {
        int ClassroomID PK
        string ClassroomName
        string Building
        int Capacity
    }
    ENROLLMENT {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

## Entities (what each table holds)
- **Student** — a person studying: name, date of birth, contact details.
- **Faculty** — a teacher; belongs to one department.
- **Course** — a subject offered by a department, worth some credits.
- **Department** — an academic unit with a name and location.
- **Classroom** — a physical room with a building and a capacity.
- **Enrollment** — the fact that a student joined a course on a date (this is the
  bridge table that resolves the many-to-many between Student and Course).

## Relationships and cardinality (and why)
- **Student — Enrollment — Course: many-to-many.** One student takes many courses;
  one course has many students. A pure M:N can't be stored directly, so the
  `Enrollment` associative entity (with its own `EnrollmentDate`) breaks it into
  two one-to-many links.
- **Faculty — Course: many-to-many.** A lecturer may teach several courses and a
  course may be team-taught, so a `Teaches` junction table is used.
- **Department — Course: one-to-many.** A department offers many courses; each
  course belongs to one department.
- **Department — Faculty: one-to-many.** A department has many staff; each staff
  member sits in one department.
- **Classroom — Course: many-to-many.** A room hosts many courses across the week
  and a course can meet in several rooms, so a `CourseSchedule` junction is used.

The one-side is marked `||`, the many-side `o{` in the diagram; `}o--o{` marks the
two many-to-many relationships (realised through junction tables in the schema).
