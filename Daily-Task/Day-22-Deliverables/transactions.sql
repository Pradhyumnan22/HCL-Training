USE tour_travel_booking;

-- Lab setup: an account table for demonstrating atomic money movement.
CREATE TABLE IF NOT EXISTS account (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    balance DECIMAL(12,2) NOT NULL CHECK (balance >= 0)
);
INSERT INTO account(account_id, account_holder, balance) VALUES
(101, 'Asha', 10000.00), (102, 'Ravi', 5000.00)
ON DUPLICATE KEY UPDATE account_holder=VALUES(account_holder);

-- Successful transfer: both balances change or neither does.
START TRANSACTION;
UPDATE account SET balance = balance - 1500 WHERE account_id = 101 AND balance >= 1500;
UPDATE account SET balance = balance + 1500 WHERE account_id = 102;
COMMIT;

-- Failed transfer: rollback restores the debit when the destination is invalid.
START TRANSACTION;
UPDATE account SET balance = balance - 700 WHERE account_id = 101 AND balance >= 700;
UPDATE account SET balance = balance + 700 WHERE account_id = 999;
ROLLBACK;

-- SAVEPOINT: keep the valid first change but undo only the invalid optional change.
START TRANSACTION;
UPDATE account SET balance = balance - 200 WHERE account_id = 101 AND balance >= 200;
SAVEPOINT after_debit;
UPDATE account SET balance = balance + 200 WHERE account_id = 999;
ROLLBACK TO SAVEPOINT after_debit;
UPDATE account SET balance = balance + 200 WHERE account_id = 102;
COMMIT;

-- Critical project operation: reserve seats and create a booking atomically.
START TRANSACTION;
SELECT available_seats INTO @available
FROM departure WHERE departure_id = 1 FOR UPDATE;
SET @requested = 2;
UPDATE departure SET available_seats = available_seats - @requested
WHERE departure_id = 1 AND available_seats >= @requested;
INSERT INTO booking(booking_id, departure_id, employee_id, seats, status, booked_on)
VALUES (1001, 1, 1, @requested, 'CONFIRMED', CURRENT_TIMESTAMP);
COMMIT;

-- Verification query: conservation of seats after the transaction.
SELECT departure_id, total_seats, available_seats,
       total_seats - available_seats AS seats_reserved
FROM departure WHERE departure_id = 1;
