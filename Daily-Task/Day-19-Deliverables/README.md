# Day 19 — CRUD Operations

MySQL scripts for the normalized tour and travel booking project.

- `schema.sql` creates the relational schema and constraints.
- `seed.sql` inserts 20 departments employees, 20 travel packages, 20 departures, and 20 bookings, plus confirmed payments.
- `queries.sql` demonstrates filters, joins, aggregates, ordering, limits, and safe transactional updates.

Run from a MySQL client:

```sql
SOURCE schema.sql;
SOURCE seed.sql;
SOURCE queries.sql;
```

The guarded updates use `WHERE` conditions and `ROW_COUNT()` verification before committing changes.
