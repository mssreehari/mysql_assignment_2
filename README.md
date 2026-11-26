# MySQL Assignment 2 – Querying Data

## Overview
This assignment focuses on practicing SQL queries and data analysis techniques using MySQL. It builds upon the database and tables created in Assignment 1 and uses the employee dataset to perform filtering, sorting, aggregation, grouping, and joins.

## Technologies Used
- MySQL
- MySQL Workbench

## Database and Tables
- **Database:** `employee`
- **Tables:** `Employees`, `Departments`, `Location`

## Queries and Analysis Performed

### 1. DISTINCT
Retrieved unique salary values from the Employees table using `DISTINCT`.

### 2. Column Aliases
Used `AS` to rename the age and salary columns in query output for better readability.

### 3. Filtering Using WHERE
- Filtered employees based on salary and joining date.
- Identified employees with missing designations.
- Updated missing designation values to `Data Scientist`.

### 4. Sorting, Limiting, and Aggregation
- Sorted employees by department ID in ascending order and salary in descending order.
- Retrieved a limited set of employees hired in 2018.
- Calculated the total salary of employees in the Finance department.
- Identified the minimum age among employees.

### 5. GROUP BY and HAVING
- Identified the maximum salary for each location.
- Calculated average salaries for designations containing the word Analyst.
- Identified departments having fewer than three employees.
- Retrieved locations where female employees had an average age below 30.

### 6. JOIN Operations
- **INNER JOIN:** Retrieved employee details along with department names.
- **LEFT JOIN:** Retrieved all departments and their employee counts, including departments without employees.
- **RIGHT JOIN:** Retrieved all locations along with assigned employee names, including locations without employees.

## Observation
The salary filtering query for employees earning more than ₹50,000 and hired before 2016 returned no matching records in the available dataset. The observed salary range was ₹35,000 to ₹45,000.

## Learning Outcomes
- Understanding `DISTINCT` and column aliases.
- Applying `WHERE` conditions and comparison operators.
- Sorting data using `ORDER BY`.
- Limiting query results using `LIMIT`.
- Using aggregate functions such as `SUM`, `MIN`, `MAX`, `AVG`, and `COUNT`.
- Applying `GROUP BY` and `HAVING`.
- Understanding and implementing `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`.
- Handling missing data and MySQL Safe Update Mode.

## Conclusion
This assignment provided practical experience in querying and analyzing relational data using MySQL. It strengthened understanding of filtering, aggregation, grouping, and joins through SQL queries on an employee database.
