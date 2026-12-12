# Day 23 AI Validation Log

AI was used to draft stream pipelines and SQL reports from written requirements. Every generated result was checked against a small known dataset, the Day 19 schema, and expected row-count/revenue logic.

## Stream corrections

| # | Generated issue | Validation and correction |
|---:|---|---|
| 1 | The first pipeline counted all orders instead of only `CONFIRMED` orders. | Added the `confirmed` predicate before `count`; known result is exactly 3. |
| 2 | The first revenue pipeline grouped cancelled orders into revenue. | Applied the status filter before `groupingBy`/`summingDouble`; expected revenue is Ooty 4500, Goa 6000, Mysore 3800. |

## SQL corrections

| # | Generated issue | Validation and correction |
|---:|---|---|
| 1 | A booking report used `COUNT(*)` after a one-to-many join, inflating counts. | Changed it to `COUNT(DISTINCT b.booking_id)`. |
| 2 | A no-booking report put `b.status = 'CONFIRMED'` in `WHERE`, turning the `LEFT JOIN` into an inner join. | Moved the status condition into the `ON` clause and retained `WHERE b.booking_id IS NULL`. |

## Known-result validation

- Java stream pipeline 1: confirmed count = `3`.
- Java stream pipeline 2: confirmed revenue = `{Ooty=4500.0, Goa=6000.0, Mysore=3800.0}`.
- Java stream pipeline 3: destinations = `[Goa, Mysore, Ooty]`.
- SQL report 1 must sum only confirmed bookings.
- SQL report 2 must use `HAVING` after grouping.
- SQL report 3 must preserve unmatched departures through `LEFT JOIN`.
