# Day 22 — Transactions

`transactions.sql` demonstrates:

- Successful bank transfer with `COMMIT`.
- Failed transfer with `ROLLBACK`.
- Partial recovery with `SAVEPOINT` and `ROLLBACK TO SAVEPOINT`.
- The project's concurrency-sensitive seat reservation using `SELECT ... FOR UPDATE`.
- A post-transaction seat-conservation query.

`TWO-SESSION-DEMO.md` documents the lost-update scenario and the row-lock correction. The scripts target the Day 19 MySQL schema and should be run in a disposable training database because they insert demonstration data.
