#SMART BUS TRANSPORTATION SYSTEM

CREATE DATABASE SQLproject;
Use SQLproject;

#Tables:
#Route Table
CREATE TABLE Route	(
route_id 	INT 			PRIMARY KEY,
start_point	VARCHAR(100) 	NOT NULL,
end_point 	VARCHAR(100) 	NOT NULL,
distance_km DECIMAL 		NOT NULL
);

#Bus Table
CREATE TABLE Bus	(
bus_id		INT 			PRIMARY KEY,
bus_number	VARCHAR(10)		NOT NULL,
route_id	INT,
FOREIGN KEY(route_id) REFERENCES Route(route_id)
);

#Drivers Table
CREATE TABLE Driver	(
driver_id			INT 			PRIMARY KEY,
name				VARCHAR(100)	NOT NULL,
experience_years	INT,
rating				DECIMAL
);

#Bus Assignement Table
CREATE TABLE Bus_Assignment	(
assignment_id	INT 	PRIMARY KEY,
bus_id			INT,
driver_id		INT,
date			DATE,
FOREIGN KEY(bus_id) REFERENCES Bus(bus_id),
FOREIGN KEY(driver_id) REFERENCES Driver(driver_id)
);

#Tickets Table
CREATE TABLE Ticket	(
ticket_id		INT		PRIMARY KEY,
bus_id			INT,
driver_id		INT,
fare			DECIMAL,
travel_date		DATE,
FOREIGN KEY(bus_id) REFERENCES Bus(bus_id),
FOREIGN KEY(driver_id) REFERENCES Driver(driver_id)
);

#Fuel Log Table
CREATE TABLE Fuel_Entry	(
Fuel_Entry_id	INT 	PRIMARY KEY,
bus_id			INT,
fuel_liters		DECIMAL,
cost			DECIMAL,
travel_date		DATE,
FOREIGN KEY(bus_id) REFERENCES Bus(bus_id)
);

#Trip_Entry Table
CREATE TABLE Trip_Entry	(
trip_id			INT		PRIMARY KEY,
bus_id			INT,
route_id		INT,
actual_trip_duration	INT,
expected_duration INT,
Date			DATE,
FOREIGN KEY(bus_id) REFERENCES Bus(bus_id),
FOREIGN KEY(route_id) REFERENCES Route(route_id)
);


#Route Table Data
INSERT INTO Route (route_id, start_point, end_point, distance_km) VALUES
(1, 'Mumbai', 'Pune', 150.50),
(2, 'Pune', 'Nashik', 210.75),
(3, 'Mumbai', 'Nashik', 180.25),
(4, 'Nashik', 'Aurangabad', 230.10),
(5, 'Aurangabad', 'Nagpur', 350.90),
(6, 'Mumbai', 'Surat', 280.00),
(7, 'Surat', 'Vadodara', 130.40),
(8, 'Vadodara', 'Ahmedabad', 150.80),
(9, 'Pune', 'Kolhapur', 230.00),
(10, 'Kolhapur', 'Goa', 200.50),
(11, 'Mumbai', 'Goa', 590.00),
(12, 'Nashik', 'Shirdi', 90.75),
(13, 'Shirdi', 'Aurangabad', 110.25),
(14, 'Pune', 'Satara', 110.50),
(15, 'Satara', 'Kolhapur', 140.20),
(16, 'Nagpur', 'Raipur', 280.30),
(17, 'Raipur', 'Bhilai', 50.40),
(18, 'Mumbai', 'Thane', 30.25),
(19, 'Thane', 'Pune', 150.60),
(20, 'Goa', 'Mangalore', 340.70);

#BUS TABLE DATA

INSERT INTO Bus (bus_id, bus_number, route_id) VALUES
(101, 'MH12AB1001', 1),
(102, 'MH12AB1002', 2),
(103, 'MH12AB1003', 3),
(104, 'MH12AB1004', 4),
(105, 'MH12AB1005', 5),
(106, 'MH12AB1006', 6),
(107, 'MH12AB1007', 7),
(108, 'MH12AB1008', 8),
(109, 'MH12AB1009', 9),
(110, 'MH12AB1010', 10),
(111, 'MH12AB1011', 11),
(112, 'MH12AB1012', 12),
(113, 'MH12AB1013', 13),
(114, 'MH12AB1014', 14),
(115, 'MH12AB1015', 15),
(116, 'MH12AB1016', 16),
(117, 'MH12AB1017', 17),
(118, 'MH12AB1018', 18),
(119, 'MH12AB1019', 19),
(120, 'MH12AB1020', 20);

#Driver Table Data

INSERT INTO Driver (driver_id, name, experience_years, rating) VALUES
(201, 'Rahul Patil', 5, 4.5),
(202, 'Suresh Kumar', 8, 4.7),
(203, 'Amit Desai', 3, 4.2),
(204, 'Prakash Singh', 10, 4.9),
(205, 'Rajesh Nair', 6, 4.4),
(206, 'Anil Sharma', 7, 4.6),
(207, 'Vikram Joshi', 2, 3.8),
(208, 'Kunal Mehta', 4, 4.1),
(209, 'Sanjay Pawar', 9, 4.8),
(210, 'Ramesh Iyer', 5, 4.3),
(211, 'Ajay Chauhan', 8, 4.6),
(212, 'Deepak Shetty', 6, 4.5),
(213, 'Mohit Verma', 7, 4.7),
(214, 'Ganesh Kulkarni', 3, 4.0),
(215, 'Nitin Rao', 5, 4.4),
(216, 'Arvind Patwardhan', 4, 4.1),
(217, 'Swapnil Jadhav', 6, 4.3),
(218, 'Sunil Chavan', 8, 4.6),
(219, 'Manoj Gokhale', 7, 4.7),
(220, 'Harish Bhosale', 2, 3.9);

#Bus Assignment Table Data

INSERT INTO Bus_Assignment (assignment_id, bus_id, driver_id, date) VALUES
(301, 101, 201, '2025-01-05'),
(302, 102, 202, '2025-01-06'),
(303, 103, 203, '2025-01-07'),
(304, 104, 204, '2025-01-08'),
(305, 105, 205, '2025-01-09'),
(306, 106, 206, '2025-01-10'),
(307, 107, 207, '2025-01-11'),
(308, 108, 208, '2025-01-12'),
(309, 109, 209, '2025-01-13'),
(310, 110, 210, '2025-01-14'),
(311, 111, 211, '2025-01-15'),
(312, 112, 212, '2025-01-16'),
(313, 113, 213, '2025-01-17'),
(314, 114, 214, '2025-01-18'),
(315, 115, 215, '2025-01-19'),
(316, 116, 216, '2025-01-20'),
(317, 117, 217, '2025-01-21'),
(318, 118, 218, '2025-01-22'),
(319, 119, 219, '2025-01-23'),
(320, 120, 220, '2025-01-24');

#Ticket Table Data

INSERT INTO Ticket (ticket_id, bus_id, driver_id, fare, travel_date) VALUES
(401, 101, 201, 450.00, '2025-01-05'),
(402, 102, 202, 500.00, '2025-01-06'),
(403, 103, 203, 420.00, '2025-01-07'),
(404, 104, 204, 600.00, '2025-01-08'),
(405, 105, 205, 550.00, '2025-01-09'),
(406, 106, 206, 700.00, '2025-01-10'),
(407, 107, 207, 480.00, '2025-01-11'),
(408, 108, 208, 520.00, '2025-01-12'),
(409, 109, 209, 610.00, '2025-01-13'),
(410, 110, 210, 570.00, '2025-01-14'),
(411, 111, 211, 490.00, '2025-01-15'),
(412, 112, 212, 530.00, '2025-01-16'),
(413, 113, 213, 580.00, '2025-01-17'),
(414, 114, 214, 560.00, '2025-01-18'),
(415, 115, 215, 610.00, '2025-01-19'),
(416, 116, 216, 590.00, '2025-01-20'),
(417, 117, 217, 540.00, '2025-01-21'),
(418, 118, 218, 620.00, '2025-01-22'),
(419, 119, 219, 640.00, '2025-01-23'),
(420, 120, 220, 550.00, '2025-01-24');

#Fuel Entry Table Data

INSERT INTO Fuel_Entry (Fuel_Entry_id, bus_id, fuel_liters, cost, travel_date) VALUES
(501, 101, 50.5, 3500.00, '2025-01-05'),
(502, 102, 60.0, 4200.00, '2025-01-06'),
(503, 103, 55.2, 3860.00, '2025-01-07'),
(504, 104, 65.0, 4550.00, '2025-01-08'),
(505, 105, 58.3, 4100.00, '2025-01-09'),
(506, 106, 70.1, 4950.00, '2025-01-10'),
(507, 107, 52.8, 3700.00, '2025-01-11'),
(508, 108, 61.4, 4300.00, '2025-01-12'),
(509, 109, 64.0, 4480.00, '2025-01-13'),
(510, 110, 59.5, 4160.00, '2025-01-14'),
(511, 111, 53.6, 3750.00, '2025-01-15'),
(512, 112, 62.1, 4350.00, '2025-01-16'),
(513, 113, 66.0, 4620.00, '2025-01-17'),
(514, 114, 57.5, 4020.00, '2025-01-18'),
(515, 115, 69.3, 4900.00, '2025-01-19'),
(516, 116, 55.7, 3890.00, '2025-01-20'),
(517, 117, 63.8, 4470.00, '2025-01-21'),
(518, 118, 68.5, 4800.00, '2025-01-22'),
(519, 119, 71.2, 4980.00, '2025-01-23'),
(520, 120, 60.3, 4250.00, '2025-01-24');

#Trip Entry Table Data

INSERT INTO Trip_Entry (trip_id, bus_id, route_id, actual_trip_duration, expected_duration, Date) VALUES
(601, 101, 1, 180, 170, '2025-01-05'),
(602, 102, 2, 200, 190, '2025-01-06'),
(603, 103, 3, 175, 170, '2025-01-07'),
(604, 104, 4, 240, 230, '2025-01-08'),
(605, 105, 5, 360, 350, '2025-01-09'),
(606, 106, 6, 300, 290, '2025-01-10'),
(607, 107, 7, 140, 130, '2025-01-11'),
(608, 108, 8, 160, 150, '2025-01-12'),
(609, 109, 9, 230, 220, '2025-01-13'),
(610, 110, 10, 210, 200, '2025-01-14'),
(611, 111, 11, 600, 590, '2025-01-15'),
(612, 112, 12, 95, 90, '2025-01-16'),
(613, 113, 13, 115, 110, '2025-01-17'),
(614, 114, 14, 115, 110, '2025-01-18'),
(615, 115, 15, 145, 140, '2025-01-19'),
(616, 116, 16, 290, 280, '2025-01-20'),
(617, 117, 17, 55, 50, '2025-01-21'),
(618, 118, 18, 35, 30, '2025-01-22'),
(619, 119, 19, 160, 150, '2025-01-23'),
(620, 120, 20, 350, 340, '2025-01-24');

#1. View All Bus Routes

SELECT
    route_id, 
    start_point, 
    end_point, 
    distance_km
FROM 
    Route
ORDER BY 
    distance_km ASC
LIMIT 10;

#2. Count the Number of Unique Buses Operating

SELECT 
    COUNT(DISTINCT bus_id) AS total_unique_buses
FROM 
    Bus;
    
#3. Identify Top 5 Highest Revenue-Generating Buses

SELECT
	Ticket.Bus_id,
    SUM(Ticket.fare) AS Total_Revenue
FROM
	Ticket
GROUP BY
	Ticket.Bus_id
ORDER BY
	Total_Revenue Desc
LIMIT 5;

#4. Identify Drivers with Above-Average Ratings

SELECT 
    Driver.driver_id,
    Driver.name,
    Driver.rating
FROM 
    Driver
WHERE 
    Driver.rating > (SELECT AVG(Driver.rating) FROM Driver)
ORDER BY 
    Driver.rating DESC;
    
#5. Find Top 5 Most Frequently Used Routes

SELECT 
    Route.route_id,
    Route.start_point,
    Route.end_point,
    COUNT(Trip_Entry.trip_id) AS total_trips
FROM 
    Route
INNER JOIN 
    Trip_Entry ON Route.route_id = Trip_Entry.route_id
GROUP BY 
    Route.route_id, Route.start_point, Route.end_point
ORDER BY 
    total_trips DESC
LIMIT 5;

#6. Display Next 5 Frequently Used Routes (Using OFFSET)

SELECT 
    Route.route_id,
    Route.start_point,
    Route.end_point,
    COUNT(Trip_Entry.trip_id) AS total_trips
FROM 
    Route
INNER JOIN 
    Trip_Entry ON Route.route_id = Trip_Entry.route_id
GROUP BY 
    Route.route_id, Route.start_point, Route.end_point
ORDER BY 
    total_trips DESC
LIMIT 5 OFFSET 5;

#7. Find Buses Operating on Specific Routes (Using IN)

SELECT 
    Bus.bus_id,
    Bus.bus_number,
    Bus.route_id
FROM 
    Bus
WHERE 
    Bus.route_id IN (1, 3, 5);
    
#8. List Drivers Having More Than 4.5 Rating (Using HAVING with GROUP BY)

SELECT 
    Driver.driver_id,
    Driver.name,
    Driver.rating
FROM 
    Driver
GROUP BY 
    Driver.driver_id, Driver.name, Driver.rating
HAVING 
    Driver.rating > 4.5
ORDER BY 
    Driver.rating DESC;
    
#9. Match Every Bus with Every Driver (Cross Join)

SELECT 
    Bus.bus_id,
    Bus.bus_number,
    Driver.driver_id,
    Driver.name
FROM 
    Bus
CROSS JOIN 
    Driver
ORDER BY 
    Driver.driver_id, Bus.bus_id
LIMIT 10;

#10. List All Bus Assignments with Route Info (LEFT JOIN & RIGHT JOIN Example)

SELECT 
    Bus_Assignment.assignment_id,
    Bus.bus_number,
    Route.start_point,
    Route.end_point,
    Bus_Assignment.date
FROM 
    Bus_Assignment
LEFT JOIN 
    Bus ON Bus_Assignment.bus_id = Bus.bus_id
RIGHT JOIN 
    Route ON Bus.route_id = Route.route_id
ORDER BY 
    Bus_Assignment.date;