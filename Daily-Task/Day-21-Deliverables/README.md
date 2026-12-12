# Day 21 — Views, Indexing, and Constraints

Run `schema.sql` and `seed.sql` from Day 19 first, then execute `constraints.sql` in MySQL. The four intentionally invalid inserts should be run individually because each is expected to fail; rollback any test transaction before continuing.

`constraints.sql` adds business-rule checks, uniqueness, cascade behavior, two justified indexes, and the `v_departure_booking_report` view. `EXPLAIN-EVIDENCE.md` documents the query plans to capture and the expected constraint results.
