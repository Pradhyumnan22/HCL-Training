USE tour_travel_booking;

-- Business-rule constraints. Names are explicit so failures identify the rule.
ALTER TABLE employee
    ADD CONSTRAINT chk_employee_email CHECK (email LIKE '%@%');

ALTER TABLE travel_package
    ADD CONSTRAINT uq_package_name_destination UNIQUE (package_name, destination);

ALTER TABLE departure
    ADD CONSTRAINT uq_package_departure_date UNIQUE (package_id, departure_date);

ALTER TABLE booking
    ADD CONSTRAINT chk_booking_status CHECK (status IN ('CONFIRMED','CANCELLED','PENDING')),
    ADD CONSTRAINT chk_booking_seats CHECK (seats > 0);

ALTER TABLE payment
    ADD CONSTRAINT chk_payment_amount CHECK (amount > 0);

-- Cascading child data when a booking is removed.
ALTER TABLE payment DROP FOREIGN KEY payment_ibfk_1;
ALTER TABLE payment ADD CONSTRAINT fk_payment_booking
    FOREIGN KEY (booking_id) REFERENCES booking(booking_id) ON DELETE CASCADE;

-- Justified indexes for the common date/report filters and booking dashboard.
CREATE INDEX idx_departure_date_package ON departure (departure_date, package_id);
CREATE INDEX idx_booking_status_departure ON booking (status, departure_id);

-- Reporting view hides joins and exposes only operational report fields.
CREATE OR REPLACE VIEW v_departure_booking_report AS
SELECT d.departure_id, d.departure_date, p.destination, p.package_name,
       COUNT(DISTINCT b.booking_id) AS booking_count,
       COALESCE(SUM(CASE WHEN b.status = 'CONFIRMED' THEN b.seats ELSE 0 END), 0) AS confirmed_seats,
       d.available_seats
FROM departure d
JOIN travel_package p ON p.package_id = d.package_id
LEFT JOIN booking b ON b.departure_id = d.departure_id
GROUP BY d.departure_id, d.departure_date, p.destination, p.package_name, d.available_seats;

SELECT * FROM v_departure_booking_report ORDER BY departure_date;

-- Constraint tests: each statement is expected to fail; run separately and rollback after tests.
-- Duplicate package name/destination: ERROR 1062 / unique constraint violation.
INSERT INTO travel_package(package_id, package_name, destination, price, duration_days)
VALUES (999, 'Ooty Escape', 'Ooty', 4000, 3);

-- Invalid negative payment: CHECK constraint violation.
INSERT INTO payment(payment_id, booking_id, amount, paid_on, method)
VALUES (999, 1, -10, CURRENT_TIMESTAMP, 'UPI');

-- Invalid booking status: CHECK constraint violation.
INSERT INTO booking(booking_id, departure_id, employee_id, seats, status, booked_on)
VALUES (999, 1, 1, 1, 'REFUNDED', CURRENT_TIMESTAMP);

-- Invalid departure capacity: CHECK constraint violation.
INSERT INTO departure(departure_id, package_id, departure_date, total_seats, available_seats)
VALUES (999, 1, '2027-12-01', 10, 11);
