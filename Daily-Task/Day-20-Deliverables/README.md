# Day 20 — Joins and Aggregations

## Deliverables

- `joins.sql` answers ten reporting questions with `INNER JOIN`, `LEFT JOIN`, self joins, `UNION`, `GROUP BY`, `HAVING`, aggregates, and filters.
- `project-reports.sql` contains five reports for the Tour & Travel Package Booking schema created on Day 19.

The reports use primary/foreign-key joins and qualify grouped columns. `COUNT(DISTINCT ...)` is used where a relationship could otherwise multiply rows, and payment totals are pre-aggregated in a subquery before joining to package reports. This keeps row counts correct and avoids duplicate report rows.

Run after Day 19 setup:

```sql
SOURCE ../Day-19-Deliverables/schema.sql;
SOURCE ../Day-19-Deliverables/seed.sql;
SOURCE project-reports.sql;
```
