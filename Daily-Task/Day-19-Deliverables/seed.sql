USE tour_travel_booking;

INSERT INTO department VALUES
(1,'Sales'),(2,'Operations'),(3,'Finance'),(4,'Support');

INSERT INTO employee VALUES
(1,1,'Asha','asha@travel.test',52000,'2024-01-10'),(2,1,'Ravi','ravi@travel.test',56000,'2024-02-12'),
(3,1,'Meera','meera@travel.test',61000,'2023-11-01'),(4,1,'Kiran','kiran@travel.test',48000,'2024-03-14'),
(5,1,'Nila','nila@travel.test',53000,'2024-04-05'),(6,2,'Dev','dev@travel.test',68000,'2023-08-20'),
(7,2,'Ishaan','ishaan@travel.test',72000,'2023-09-18'),(8,2,'Tara','tara@travel.test',59000,'2024-01-22'),
(9,2,'Arun','arun@travel.test',63000,'2024-05-09'),(10,2,'Pooja','pooja@travel.test',75000,'2022-12-02'),
(11,3,'Vikram','vikram@travel.test',81000,'2022-07-11'),(12,3,'Sana','sana@travel.test',67000,'2023-06-21'),
(13,3,'Mohan','mohan@travel.test',73000,'2023-10-30'),(14,3,'Latha','latha@travel.test',62000,'2024-02-07'),
(15,3,'Rhea','rhea@travel.test',88000,'2021-09-15'),(16,4,'Kabir','kabir@travel.test',47000,'2024-06-01'),
(17,4,'Anu','anu@travel.test',51000,'2024-06-03'),(18,4,'Farhan','farhan@travel.test',55000,'2023-03-12'),
(19,4,'Divya','divya@travel.test',58000,'2022-11-25'),(20,4,'Joel','joel@travel.test',49000,'2024-07-18');

INSERT INTO travel_package VALUES
(1,'Ooty Escape','Ooty',4500,4),(2,'Goa Beach','Goa',6000,5),(3,'Mysore Heritage','Mysore',3800,3),
(4,'Coorg Hills','Coorg',5200,4),(5,'Kerala Backwaters','Kerala',7200,6),(6,'Jaipur Forts','Jaipur',6800,5),
(7,'Manali Snow','Manali',9000,7),(8,'Pondicherry Calm','Pondicherry',3500,3),(9,'Rajasthan Trail','Jodhpur',7600,6),
(10,'Darjeeling Tea','Darjeeling',8200,6),(11,'Andaman Blue','Andaman',12000,7),(12,'Kashmir Valley','Kashmir',11000,7),
(13,'Hampi Ruins','Hampi',4100,4),(14,'Rishikesh Adventure','Rishikesh',5700,5),(15,'Sikkim Peaks','Sikkim',9800,7),
(16,'Mumbai City','Mumbai',3300,3),(17,'Shillong Hills','Shillong',6900,5),(18,'Kodaikanal Lake','Kodaikanal',4300,4),
(19,'Agra Heritage','Agra',2900,2),(20,'Lakshadweep Coral','Lakshadweep',13500,7);

INSERT INTO departure VALUES
(1,1,'2026-11-01',20,14),(2,2,'2026-11-05',25,18),(3,3,'2026-11-10',15,10),(4,4,'2026-11-15',20,16),
(5,5,'2026-11-20',30,22),(6,6,'2026-11-25',25,20),(7,7,'2026-12-01',18,12),(8,8,'2026-12-05',20,17),
(9,9,'2026-12-10',22,15),(10,10,'2026-12-15',20,13),(11,11,'2026-12-20',16,9),(12,12,'2026-12-25',18,11),
(13,13,'2027-01-02',20,16),(14,14,'2027-01-08',24,19),(15,15,'2027-01-15',18,12),(16,16,'2027-01-20',30,25),
(17,17,'2027-01-25',20,14),(18,18,'2027-02-01',20,16),(19,19,'2027-02-05',25,21),(20,20,'2027-02-10',16,10);

INSERT INTO booking VALUES
(1,1,1,2,'CONFIRMED','2026-10-01 09:00:00'),(2,2,2,1,'CONFIRMED','2026-10-02 10:00:00'),
(3,3,3,2,'PENDING','2026-10-03 11:00:00'),(4,4,4,1,'CONFIRMED','2026-10-04 12:00:00'),
(5,5,5,3,'CONFIRMED','2026-10-05 13:00:00'),(6,6,6,1,'CANCELLED','2026-10-06 14:00:00'),
(7,7,7,2,'CONFIRMED','2026-10-07 09:30:00'),(8,8,8,1,'PENDING','2026-10-08 10:30:00'),
(9,9,9,2,'CONFIRMED','2026-10-09 11:30:00'),(10,10,10,1,'CONFIRMED','2026-10-10 12:30:00'),
(11,11,11,2,'CONFIRMED','2026-10-11 13:30:00'),(12,12,12,1,'CANCELLED','2026-10-12 14:30:00'),
(13,13,13,2,'CONFIRMED','2026-10-13 09:15:00'),(14,14,14,1,'PENDING','2026-10-14 10:15:00'),
(15,15,15,2,'CONFIRMED','2026-10-15 11:15:00'),(16,16,16,1,'CONFIRMED','2026-10-16 12:15:00'),
(17,17,17,2,'CONFIRMED','2026-10-17 13:15:00'),(18,18,18,1,'CANCELLED','2026-10-18 14:15:00'),
(19,19,19,2,'CONFIRMED','2026-10-19 09:45:00'),(20,20,20,1,'PENDING','2026-10-20 10:45:00');

INSERT INTO payment SELECT booking_id, booking_id, seats * 1000, booked_on, 'UPI' FROM booking WHERE status='CONFIRMED';
