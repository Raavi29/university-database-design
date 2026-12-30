# DBMS — plain-language guide (University Database System)

The longer study notes for this project. Commands run from the top folder of the repo.


Five linked assignments that design one database and then query it.

- **er-diagram.md** (Assignment 1) — the entities, relationships and cardinalities,
  with a Mermaid ER diagram that renders on GitHub. Export it to PNG for the zip.
- **schema.sql** + **NORMALIZATION.md** (Assignment 2) — the relational schema
  (PK/FK/datatypes) and the full UNF → 1NF → 2NF → 3NF → BCNF working, with the
  functional dependencies and why each split is made.
- **relational-algebra.md** (Assignment 3) — σ, π, ρ, ∪, ∩, −, ×, ⋈ and two
  complex queries, each with its SQL equivalent.
- **oracle_assignment4.sql** — SELECT, aliases, DISTINCT, concatenation/arithmetic,
  WHERE/BETWEEN/IN/LIKE/IS NULL, ORDER BY, GROUP BY/HAVING, group functions, and
  INNER/OUTER/SELF/CROSS joins.
- **oracle_assignment5.sql** — single-row, date, numeric, nested and conversion
  functions (UPPER, SUBSTR, NVL, NULLIF, COALESCE, TO_CHAR...), subqueries, and
  DDL/DML (TRUNCATE, DROP, ALTER, RENAME, INSERT/UPDATE/DELETE).

## Run
Oracle (the course's target): run the `.sql` files in SQL*Plus / SQL Developer.
Assignments 4–5 use Oracle-only bits (`||`, `SYSDATE`, `dual`, `TO_DATE`, `ROWNUM`).

See the schema and joins work with no install:
```
python verify.py
```
It loads `schema.sql` into SQLite and checks the relationships resolve correctly
(e.g. Dr. Smith's students come out as Asha and Bhavin).

## The big idea
Design once (ER), turn it into tables, **normalize** to kill redundancy, then every
real question is a combination of the relational-algebra operations — which is
exactly what SQL `SELECT/JOIN/WHERE` compiles down to.
