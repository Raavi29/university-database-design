# University database design

One database taken from a drawing to working queries: entities, tables, normalization, relational algebra and SQL.

| File | What it covers |
|---|---|
| `er-diagram.md` | Entities, relationships and an ER diagram that shows on GitHub |
| `NORMALIZATION.md` | From one messy table to BCNF, with the reason for each split |
| `schema.sql` | The final tables with keys and sample rows |
| `relational-algebra.md` | Each operation, and two longer queries with their SQL version |
| `oracle_assignment4.sql` | Filtering, grouping and every kind of join, for Oracle |
| `oracle_assignment5.sql` | Functions, subqueries and changing data, for Oracle |

## Run it

```
python verify.py
```

This loads `schema.sql` into SQLite and checks that the relationships work. The two Oracle files use Oracle-only features and need SQL*Plus or SQL Developer. They have not been run against a real Oracle server.

There are also short [study notes](docs/GUIDE.md).

## About this repo

This is a worked project based on a Tutedude course, and I am still studying it. It is coursework, not original research, and nothing here was submitted to the course.
