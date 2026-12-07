# Tour & Travel Package Booking — 3NF ER Design

```mermaid
erDiagram
    APP_USER ||--o{ BOOKING : creates
    PACKAGE ||--o{ ITINERARY_DAY : contains
    PACKAGE ||--o{ DEPARTURE : schedules
    DEPARTURE ||--o{ BOOKING : receives
    BOOKING ||--o{ CO_TRAVELLER : includes
    BOOKING ||--o{ INSTALMENT : has
    INSTALMENT ||--o{ PAYMENT : settled_by
    BOOKING ||--o| CANCELLATION : may_have
    APP_USER ||--o{ REVIEW : writes
    PACKAGE ||--o{ REVIEW : receives

    APP_USER {
        bigint user_id PK
        varchar name
        varchar email UK
        varchar role
    }
    PACKAGE {
        bigint package_id PK
        varchar name
        varchar destination
        decimal base_price
        int duration_days
    }
    ITINERARY_DAY {
        bigint itinerary_day_id PK
        bigint package_id FK
        int day_number
        varchar activity
    }
    DEPARTURE {
        bigint departure_id PK
        bigint package_id FK
        date departure_date
        int total_seats
    }
    BOOKING {
        bigint booking_id PK
        bigint departure_id FK
        bigint traveller_id FK
        int seat_count
        varchar status
        decimal total_amount
    }
    CO_TRAVELLER {
        bigint co_traveller_id PK
        bigint booking_id FK
        varchar name
        varchar masked_id_proof
    }
    INSTALMENT {
        bigint instalment_id PK
        bigint booking_id FK
        int instalment_number
        decimal amount_due
        date due_date
    }
    PAYMENT {
        bigint payment_id PK
        bigint instalment_id FK
        decimal amount_paid
        timestamp paid_at
    }
    CANCELLATION {
        bigint cancellation_id PK
        bigint booking_id FK UK
        decimal refund_amount
        varchar reason
    }
    REVIEW {
        bigint review_id PK
        bigint package_id FK
        bigint reviewer_id FK
        int rating
        varchar comment
    }
```

## Design and key justification

- Every table has a surrogate primary key; natural uniqueness is enforced where appropriate (`APP_USER.email`, `CANCELLATION.booking_id`, and `(package_id, day_number)`).
- `BOOKING` references `DEPARTURE`, not `PACKAGE` directly, so a booking always belongs to one scheduled departure and its seat limit.
- `CO_TRAVELLER`, `INSTALMENT`, and `PAYMENT` are separate child tables because each booking can contain many of each.
- ID proof is stored as `masked_id_proof` to meet the project privacy requirement.
- Package, departure, traveller, payment, and review facts are stored once, removing update anomalies and producing a 3NF design.
