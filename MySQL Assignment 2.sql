SHOW DATABASES;
USE employee;
SELECT DISTINCT salary
FROM Employees;

SELECT
    age AS Employee_Age,
    salary AS Employee_Salary
FROM Employees;
select * from employees;


SELECT *
FROM Employees
WHERE salary > 50000;

SELECT *
FROM Employees
WHERE designation IS NULL;

SET SQL_SAFE_UPDATES = 0;

UPDATE Employees
SET designation = 'Data Scientist'
WHERE designation IS NULL;

#sorting

SELECT *
FROM Employees
ORDER BY department_id ASC, salary DESC;

SELECT *
FROM Employees
WHERE YEAR(hire_date) = 2018
LIMIT 5;

SELECT SUM(salary) AS Total_Finance_Salary
FROM Employees
INNER JOIN Departments
ON Employees.department_id = Departments.department_id
WHERE Departments.department_name = 'Finance';

SELECT MIN(age) AS Minimum_Age
FROM Employees;

SELECT
    Location.location,
    MAX(Employees.salary) AS Maximum_Salary
FROM Employees
INNER JOIN Location
ON Employees.location_id = Location.location_id
GROUP BY Location.location;

SELECT
    designation,
    AVG(salary) AS Average_Salary
FROM Employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;

SELECT
    Departments.department_name,
    COUNT(Employees.employee_id) AS Employee_Count
FROM Departments
LEFT JOIN Employees
ON Departments.department_id = Employees.department_id
GROUP BY Departments.department_id, Departments.department_name
HAVING COUNT(Employees.employee_id) < 3;

SELECT
    Location.location,
    AVG(Employees.age) AS Average_Age
FROM Employees
INNER JOIN Location
ON Employees.location_id = Location.location_id
WHERE Employees.gender = 'F'
GROUP BY Location.location
HAVING AVG(Employees.age) < 30;

#Joins

SELECT
    Employees.employee_name,
    Employees.designation,
    Departments.department_name
FROM Employees
INNER JOIN Departments
ON Employees.department_id = Departments.department_id;

SELECT
    Departments.department_name,
    COUNT(Employees.employee_id) AS Total_Employees
FROM Departments
LEFT JOIN Employees
ON Departments.department_id = Employees.department_id
GROUP BY Departments.department_id, Departments.department_name;

SELECT
    Location.location,
    Employees.employee_name
FROM Employees
RIGHT JOIN Location
ON Employees.location_id = Location.location_id;