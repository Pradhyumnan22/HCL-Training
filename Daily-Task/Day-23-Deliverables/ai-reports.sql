USE tour_travel_booking;

-- SQL report 1: confirmed revenue by destination.
SELECT p.destination, SUM(p.price * b.seats) AS confirmed_revenue
FROM travel_package p JOIN departure d ON d.package_id = p.package_id
JOIN booking b ON b.departure_id = d.departure_id
WHERE b.status = 'CONFIRMED'
GROUP BY p.destination;

-- SQL report 2: departments with at least five confirmed bookings.
SELECT dep.department_name, COUNT(DISTINCT b.booking_id) AS confirmed_bookings
FROM department dep JOIN employee e ON e.department_id = dep.department_id
JOIN booking b ON b.employee_id = e.employee_id
WHERE b.status = 'CONFIRMED'
GROUP BY dep.department_id, dep.department_name
HAVING COUNT(DISTINCT b.booking_id) >= 5;

-- SQL report 3: departures with no confirmed booking (LEFT JOIN + NULL check).
SELECT d.departure_id, p.destination
FROM departure d JOIN travel_package p ON p.package_id = d.package_id
LEFT JOIN booking b ON b.departure_id = d.departure_id AND b.status = 'CONFIRMED'
WHERE b.booking_id IS NULL;
