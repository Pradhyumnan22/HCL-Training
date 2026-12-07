USE tour_travel_booking;

-- Basic filters: WHERE, IN, BETWEEN, LIKE, IS NULL, ORDER BY, LIMIT.
SELECT * FROM employee WHERE salary BETWEEN 50000 AND 70000 ORDER BY salary DESC;
SELECT * FROM employee WHERE employee_name LIKE 'A%';
SELECT * FROM employee WHERE department_id IN (1, 2) ORDER BY employee_name;
SELECT * FROM booking WHERE status IS NULL;
SELECT * FROM travel_package WHERE price BETWEEN 4000 AND 8000 ORDER BY price LIMIT 10;
SELECT * FROM travel_package WHERE destination LIKE '%a%';

-- Travel reports using joins and aggregates.
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM department d LEFT JOIN employee e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name ORDER BY employee_count DESC;
SELECT p.destination, COUNT(b.booking_id) AS bookings
FROM travel_package p JOIN departure d ON d.package_id=p.package_id
JOIN booking b ON b.departure_id=d.departure_id
GROUP BY p.package_id, p.destination ORDER BY bookings DESC;
SELECT status, COUNT(*) AS total_bookings FROM booking GROUP BY status;

-- Safe transaction: update only a confirmed booking, then verify before commit.
START TRANSACTION;
UPDATE booking SET status='CANCELLED'
WHERE booking_id=3 AND status='CONFIRMED';
SELECT ROW_COUNT() AS rows_changed;
COMMIT;

-- Safe seat update with a guard against negative inventory.
START TRANSACTION;
UPDATE departure d JOIN booking b ON b.departure_id=d.departure_id
SET d.available_seats = d.available_seats + b.seats
WHERE b.booking_id=6 AND b.status='CANCELLED' AND d.available_seats + b.seats <= d.total_seats;
COMMIT;
