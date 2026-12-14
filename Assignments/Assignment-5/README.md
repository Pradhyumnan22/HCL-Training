# Assignment 5 — SQL and Database

## Files

- `assignment5.sql` creates the schema, inserts 10 students, 5 courses, and enrollment data, then runs all required queries and transaction tests.
- `SCHEMA-DIAGRAM.md` contains the ER diagram.
- `QUERY-OUTPUTS.txt` records representative query and transaction results.

## Normalization

Student details, course details, and enrollment facts are separated into three tables. Student and course attributes depend only on their own primary keys. Enrollment stores the relationship and marks, with foreign keys to both parent tables. The unique `(student_id, course_id)` constraint prevents duplicate enrollment. This is in 3NF and avoids repeating student or course data.

## Transaction behavior

The rollback test temporarily changes enrollment 3 to 100 marks, confirms the change, and then rolls it back; the original value 47 remains. The second transaction changes the mark to 50 and commits it, making that update durable. `COMMIT` preserves all changes in the transaction, while `ROLLBACK` atomically undoes them.
