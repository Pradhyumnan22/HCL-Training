USE tour_travel_booking;

-- Report 1: bookings with package and departure details; one row per booking.
SELECT b.booking_id, e.employee_name AS traveller, p.package_name,
       d.departure_date, b.seats, b.status
FROM booking b
JOIN employee e ON e.employee_id = b.employee_id
JOIN departure d ON d.departure_id = b.departure_id
JOIN travel_package p ON p.package_id = d.package_id
ORDER BY d.departure_date, b.booking_id;

-- Report 2: booking count and seats by destination, without duplicate joins.
SELECT p.destination, COUNT(DISTINCT b.booking_id) AS booking_count,
       SUM(b.seats) AS seats_booked
FROM travel_package p JOIN departure d ON d.package_id = p.package_id
JOIN booking b ON b.departure_id = d.departure_id AND b.status = 'CONFIRMED'
GROUP BY p.package_id, p.destination ORDER BY seats_booked DESC;

-- Report 3: departures with remaining capacity below five seats.
SELECT d.departure_id, p.destination, d.departure_date, d.available_seats
FROM departure d JOIN travel_package p ON p.package_id = d.package_id
WHERE d.available_seats < 5 ORDER BY d.available_seats, d.departure_date;

-- Report 4: departments whose confirmed booking count is at least five.
SELECT dep.department_name, COUNT(DISTINCT b.booking_id) AS confirmed_bookings
FROM department dep JOIN employee e ON e.department_id = dep.department_id
JOIN booking b ON b.employee_id = e.employee_id AND b.status = 'CONFIRMED'
GROUP BY dep.department_id, dep.department_name
HAVING COUNT(DISTINCT b.booking_id) >= 5;

-- Report 5: payment totals by package, with a pre-aggregated payment subquery.
SELECT p.package_name, COALESCE(payments.total_paid, 0) AS total_paid
FROM travel_package p
JOIN departure d ON d.package_id = p.package_id
JOIN booking b ON b.departure_id = d.departure_id
LEFT JOIN (
    SELECT b2.booking_id, SUM(py.amount) AS total_paid
    FROM booking b2 JOIN payment py ON py.booking_id = b2.booking_id
    GROUP BY b2.booking_id
) payments ON payments.booking_id = b.booking_id
GROUP BY p.package_id, p.package_name, payments.total_paid
ORDER BY total_paid DESC;
