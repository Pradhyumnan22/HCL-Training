# Day 22 Two-Session Concurrency Demonstration

Open two MySQL clients connected to `tour_travel_booking`.

## Lost-update scenario

Session A:

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT available_seats FROM departure WHERE departure_id = 1;
-- pause here
```

Session B:

```sql
START TRANSACTION;
SELECT available_seats FROM departure WHERE departure_id = 1;
UPDATE departure SET available_seats = available_seats - 3 WHERE departure_id = 1;
COMMIT;
```

If Session A calculates a new value from its stale read and writes it without a guard, its update can overwrite Session B's change. This is the lost-update risk.

## Corrected operation

Both sessions must lock the row before calculating or changing seats:

```sql
START TRANSACTION;
SELECT available_seats FROM departure WHERE departure_id = 1 FOR UPDATE;
UPDATE departure
SET available_seats = available_seats - 2
WHERE departure_id = 1 AND available_seats >= 2;
-- check ROW_COUNT() = 1 before inserting the booking
COMMIT;
```

`FOR UPDATE` serializes writers for the departure row. The second session waits, then reads the committed value and cannot overbook. If the guarded update changes zero rows, the application rolls back.

## Isolation awareness

`READ COMMITTED` avoids dirty reads, while `REPEATABLE READ` gives a stable snapshot for ordinary reads. The explicit row lock is still required for the seat-counter update because the operation is read-modify-write.
