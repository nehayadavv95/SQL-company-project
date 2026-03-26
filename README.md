 SQL Company Data Analysis Project
 Project Overview

This project demonstrates the use of SQL to analyze a company's internal data, including employees, departments, and orders.
The goal is to extract meaningful insights using SQL queries such as aggregation, joins, and window functions.

 Database Structure

The database consists of three main tables:

Departments → Stores department details
Employees → Contains employee information like salary and department
Orders → Tracks order transactions handled by employees

 Key SQL Operations Used
 -Aggregate Functions: SUM(), COUNT(), AVG()
 -Grouping: GROUP BY
 -Joins: INNER JOIN
- Window Functions: RANK()
- Sorting: ORDER BY

  Sample Analysis Performed
1. Total Salary Expense

Calculated total salary paid by the company:

SELECT SUM(salary) FROM Employees;

2. Employee Count

Counted total number of employees:

SELECT COUNT(*) FROM Employees;

3. Department wise Salary Analysis
SELECT dept_id, AVG(salary)
FROM Employees
GROUP BY dept_id;

4. Employee Ranking Based on Sales
SELECT 
    e.name,
    SUM(o.order_amount) AS total_sales,
    RANK() OVER (ORDER BY SUM(o.order_amount) DESC) AS rank_no
FROM employees e
JOIN orders o
ON e.emp_id = o.emp_id
GROUP BY e.name;

Tools Used
-MySQL Workbench
-SQL

Key Insights
-Identified top-performing employees based on sales
-Analyzed salary distribution across departments
-Evaluated company-wide salary expenses
-Derived meaningful business insights from raw data
