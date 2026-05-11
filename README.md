# Smart Bus Transportation System – SQL Project

## Project Overview
The **Smart Bus Transportation System** is a SQL-based database management and analytics project designed to improve transportation operations through data-driven insights.

This project focuses on managing and analyzing:

- Bus Routes
- Buses
- Drivers
- Ticket Revenue
- Trip Records
- Bus Assignments

Using SQL queries and relational database concepts, the project helps transportation management improve:

- Route planning
- Resource allocation
- Driver performance analysis
- Revenue tracking
- Operational efficiency

---

# Project Objectives

- Manage transportation-related data efficiently using SQL.
- Perform real-world business analysis using database queries.
- Demonstrate advanced SQL concepts and operations.
- Extract meaningful business insights from transportation data.

---

# Technologies Used

| Technology    | Purpose              |
|---------------|----------------------|
| SQL           | Query Writing        |
| MySQL         | Database Management  |
| DBMS Concepts | Database Design      |
| PowerPoint    | Project Presentation |

---

# Database Tables

## 1️. Bus Table
Stores bus-related information.

| Column Name | Description    |
|-------------|----------------|
| bus_id      | Unique Bus ID  |
| bus_number  | Bus Number     |
| route_id    | Assigned Route |

---

## 2️. Route Table
Stores route details.

| Column Name | Description                |
|-------------|----------------------------|
| route_id    | Unique Route ID            |
| start_point | Starting Location          |
| end_point   | Destination                |
| distance_km | Distance Between Locations |

---

## 3️. Driver Table
Stores driver information and ratings.

| Column Name | Description      |
|-------------|------------------|
| driver_id   | Unique Driver ID |
| name        | Driver Name      |
| rating      | Driver Rating    |

---

## 4️. Ticket Table
Stores ticket and fare details.

| Column Name | Description |
|-------------|-------------|
| ticket_id   | Ticket ID   |
| bus_id      | Bus Used    |
| fare        | Ticket Fare |

---

## 5️. Trip_Entry Table
Stores trip records.

| Column Name | Description    |
|-------------|----------------|
| trip_id     | Unique Trip ID |
| route_id    | Route Used     |

---

## 6️. Bus_Assignment Table
Stores bus assignment details.

| Column Name   | Description     |
|---------------|-----------------|
| assignment_id | Assignment ID   |
| bus_id        | Assigned Bus    |
| date          | Assignment Date |

---

# Problem Statements & SQL Analysis

---

# 🔹 Problem Statement 1  
## View All Bus Routes

### Why We Chose This Problem Statement
Before performing advanced analytics, management needs a clear understanding of all available routes, including distance and destination details.

### Business Purpose
- Helps understand operational coverage.
- Assists in future route planning.

### SQL Concepts Used
- `SELECT`
- `ORDER BY`
- `LIMIT`

### Solution
Displays the 10 shortest bus routes.

---

# 🔹 Problem Statement 2  
## Count the Number of Unique Buses Operating

### Why We Chose This Problem Statement
Knowing the number of active buses helps track fleet utilization and maintenance planning.

### Business Purpose
- Fleet monitoring
- Maintenance management

### SQL Concepts Used
- `COUNT()`
- `DISTINCT`

### Solution
Displays the total number of unique buses operating.

---

# 🔹 Problem Statement 3  
## Identify Top 5 Highest Revenue-Generating Buses

### Why We Chose This Problem Statement
Revenue analysis helps identify the buses generating maximum profit.

### Business Purpose
- Optimize scheduling
- Improve profitability
- Prioritize maintenance

### SQL Concepts Used
- `SUM()`
- `GROUP BY`
- `ORDER BY`
- `LIMIT`

### Solution
Displays the top 5 buses generating the highest revenue.

---

# 🔹 Problem Statement 4  
## Identify Drivers with Above-Average Ratings

### Why We Chose This Problem Statement
Driver performance analysis helps maintain service quality.

### Business Purpose
- Reward top performers
- Improve customer satisfaction

### SQL Concepts Used
- `AVG()`
- Subquery
- `WHERE`

### Solution
Displays drivers whose ratings are above the company average.

---

# 🔹 Problem Statement 5  
## Find Top 5 Most Frequently Used Routes

### Why We Chose This Problem Statement
Understanding route demand helps improve scheduling and fuel management.

### Business Purpose
- Better bus allocation
- Fuel optimization
- Demand analysis

### SQL Concepts Used
- `INNER JOIN`
- `COUNT()`
- `GROUP BY`
- `ORDER BY`

### Solution
Displays the top 5 most frequently used routes.

---

# 🔹 Problem Statement 6  
## Display Next 5 Frequently Used Routes (Using OFFSET)

### Why We Chose This Problem Statement
Allows analysis beyond the top 5 routes for deeper operational planning.

### Business Purpose
- Detailed route analysis
- Better planning decisions

### SQL Concepts Used
- `OFFSET`
- `LIMIT`
- `ORDER BY`

### Solution
Displays routes ranked from 6th to 10th based on trip frequency.

---

# 🔹 Problem Statement 7  
## Find Buses Operating on Specific Routes (Using IN)

### Why We Chose This Problem Statement
Helps identify buses running on selected important routes.

### Business Purpose
- Resource allocation
- Route-specific management

### SQL Concepts Used
- `IN`

### Solution
Displays buses operating on routes 1, 3, and 5.

---

# 🔹 Problem Statement 8  
## List Drivers Having More Than 4.5 Rating (Using HAVING with GROUP BY)

### Why We Chose This Problem Statement
High-rated drivers are valuable for premium and long-distance services.

### Business Purpose
- Improve service quality
- Driver performance recognition

### SQL Concepts Used
- `HAVING`
- `GROUP BY`

### Solution
Displays drivers with ratings above 4.5.

---

# 🔹 Problem Statement 9  
## Display First 10 Bus-Driver Combinations (Using CROSS JOIN)

### Why We Chose This Problem Statement
Understanding all possible bus-driver combinations helps improve scheduling flexibility.

### Business Purpose
- Resource planning
- Driver training allocation

### SQL Concepts Used
- `CROSS JOIN`
- `ORDER BY`
- `LIMIT`

### Solution
Displays the first 10 possible bus-driver combinations.

---

# 🔹 Problem Statement 10  
## List All Bus Assignments with Route Info (LEFT JOIN & RIGHT JOIN)

### Why We Chose This Problem Statement
Combining assignment and route information helps identify operational gaps.

### Business Purpose
- Detect unassigned routes
- Improve operational planning

### SQL Concepts Used
- `LEFT JOIN`
- `RIGHT JOIN`

### Solution
Displays detailed bus assignments along with route information.

---

# Key Business Insights

- Identified highest revenue-generating buses.
- Found most frequently used routes.
- Detected top-performing drivers.
- Improved visibility of operational gaps.
- Enhanced route and assignment planning.

---

# SQL Concepts Demonstrated

This project demonstrates practical implementation of:

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- LIMIT
- OFFSET
- COUNT()
- SUM()
- AVG()
- DISTINCT
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- CROSS JOIN
- Subqueries

---

# Future Improvements

Future enhancements can include:

- Passenger Management System
- Online Ticket Booking
- Real-Time Bus Tracking
- Power BI Dashboard Integration
- Predictive Analytics for Route Demand
- Maintenance Tracking System

---

# Project Presentation Includes

- SQL Queries
- Output Screenshots
- Business Explanations
- Real-World Use Cases

---

# Learning Outcomes

Through this project, we learned:

- Advanced SQL Query Writing
- Database Design Concepts
- Business-Oriented Data Analysis
- Join Operations & Aggregations
- Real-World Problem Solving Using SQL

---

# Conclusion

The **Smart Bus Transportation System** project demonstrates how SQL can be used to solve real-world transportation and operational problems.

The project combines database management with business analytics to improve:

- Decision-making
- Resource utilization
- Route planning
- Revenue analysis
- Operational efficiency

---

# Author

## Samiksha Pawar

---