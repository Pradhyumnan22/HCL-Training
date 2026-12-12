# Day 21 EXPLAIN and Constraint Evidence

## Index justification

1. `idx_departure_date_package(departure_date, package_id)` supports the departure calendar filtered or sorted by date and then joined to a package.
2. `idx_booking_status_departure(status, departure_id)` supports the admin dashboard's confirmed-booking filter and departure grouping.

Run:

```sql
EXPLAIN SELECT d.departure_id, d.departure_date, p.package_name
FROM departure d JOIN travel_package p ON p.package_id = d.package_id
WHERE d.departure_date BETWEEN '2026-11-01' AND '2026-12-31'
ORDER BY d.departure_date;

EXPLAIN SELECT departure_id, COUNT(*)
FROM booking WHERE status = 'CONFIRMED'
GROUP BY departure_id;
```

Expected evidence after setup:

```text
departure calendar: possible_keys includes idx_departure_date_package
confirmed booking report: possible_keys includes idx_booking_status_departure
```

## Constraint test results

| Test | Expected result |
|---|---|
| Duplicate package name + destination | Rejected by `uq_package_name_destination` |
| Negative payment amount | Rejected by `chk_payment_amount` |
| Unknown booking status | Rejected by `chk_booking_status` |
| Available seats greater than total seats | Rejected by the existing departure capacity check |
| Delete booking with payment | Payment rows removed through `ON DELETE CASCADE` |

The final view is `v_departure_booking_report`. It aggregates with `COUNT(DISTINCT b.booking_id)` so a booking is not duplicated by joins.
