DROP DATABASE IF EXISTS tour_travel_booking;
CREATE DATABASE tour_travel_booking;
USE tour_travel_booking;

CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    salary DECIMAL(10,2) NOT NULL CHECK (salary > 0),
    joined_on DATE NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

CREATE TABLE travel_package (
    package_id INT PRIMARY KEY,
    package_name VARCHAR(120) NOT NULL,
    destination VARCHAR(80) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    duration_days INT NOT NULL CHECK (duration_days > 0)
);

CREATE TABLE departure (
    departure_id INT PRIMARY KEY,
    package_id INT NOT NULL,
    departure_date DATE NOT NULL,
    total_seats INT NOT NULL CHECK (total_seats > 0),
    available_seats INT NOT NULL CHECK (available_seats BETWEEN 0 AND total_seats),
    FOREIGN KEY (package_id) REFERENCES travel_package(package_id)
);

CREATE TABLE booking (
    booking_id INT PRIMARY KEY,
    departure_id INT NOT NULL,
    employee_id INT NOT NULL,
    seats INT NOT NULL CHECK (seats > 0),
    status ENUM('CONFIRMED','CANCELLED','PENDING') NOT NULL DEFAULT 'PENDING',
    booked_on DATETIME NOT NULL,
    FOREIGN KEY (departure_id) REFERENCES departure(departure_id),
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id)
);

CREATE TABLE payment (
    payment_id INT PRIMARY KEY,
    booking_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    paid_on DATETIME NOT NULL,
    method ENUM('CARD','UPI','CASH') NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES booking(booking_id)
);
