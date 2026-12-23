"""Loads the UDS schema into SQLite and runs the key joins/subqueries to prove
the schema and relationships are correct. Oracle-only syntax (||, SYSDATE, dual,
TO_DATE, ROWNUM) is exercised in the .sql files, not here. Run: python verify.py"""
import re, sqlite3

def main():
    conn = sqlite3.connect(":memory:"); conn.execute("PRAGMA foreign_keys=ON")
    conn.executescript(open("schema.sql").read())
    cur = conn.cursor(); checks = []
    checks.append(("4 students", cur.execute("SELECT COUNT(*) FROM Student").fetchone()[0]==4))
    # students taught by Dr. Smith (teaches DB Systems -> Asha, Bhavin)
    rows = cur.execute("""SELECT DISTINCT s.Name FROM Student s
        JOIN Enrollment e ON s.StudentID=e.StudentID
        JOIN Teaches t ON e.CourseID=t.CourseID
        JOIN Faculty f ON t.FacultyID=f.FacultyID
        WHERE f.Name='Dr. Smith' ORDER BY s.Name""").fetchall()
    checks.append(("Dr. Smith's students = Asha, Bhavin", [r[0] for r in rows]==["Asha Rao","Bhavin Shah"]))
    # CS faculty who teach
    rows = cur.execute("""SELECT DISTINCT f.Name FROM Faculty f
        JOIN Teaches t ON f.FacultyID=t.FacultyID
        JOIN Course c ON t.CourseID=c.CourseID
        JOIN Department d ON c.DepartmentID=d.DepartmentID
        WHERE d.DepartmentName='Computer Science'""").fetchall()
    checks.append(("CS teaching faculty found", len(rows)>=2))
    # set difference: students not in DB Systems
    n = cur.execute("""SELECT COUNT(*) FROM (
        SELECT StudentID FROM Student EXCEPT
        SELECT e.StudentID FROM Enrollment e JOIN Course c ON e.CourseID=c.CourseID
        WHERE c.CourseName='Database Systems')""").fetchone()[0]
    checks.append(("some students not in DB Systems", n>0))
    ok=True
    for name,p in checks:
        print(("PASS " if p else "FAIL ")+name); ok=ok and p
    print("\nAll DBMS checks passed." if ok else "\nFAILED"); return 0 if ok else 1

if __name__=="__main__":
    raise SystemExit(main())
