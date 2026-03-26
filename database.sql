CREATE database practice_company;
USE  practice_company;

CREATE TABLE Departments(
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50)
);
CREATE TABLE Employees(
emp_id INT PRIMARY KEY,
name VARCHAR(50),
age INT,
salary FLOAT,
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);
CREATE TABLE Orders(
order_id INT PRIMARY KEY,
emp_id INT,
order_amount FLOAT,
order_date DATE,
FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);
INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'Sales'),
(3, 'IT');

INSERT INTO Employees VALUES
(101, 'Neha', 22, 40000, 2),
(102, 'Rahul', 25, 50000, 3),
(103, 'Amit', 30, 60000, 2),
(104, 'Priya', 28, 45000, 1),
(105, 'Karan', 26, 55000, 3);

INSERT INTO Orders VALUES
(1, 101, 2000, '2024-01-10'),
(2, 102, 5000, '2024-01-12'),
(3, 101, 3000, '2024-02-05'),
(4, 103, 7000, '2024-02-20'),
(5, 104, 2500, '2024-03-01'),
(6, 105, 4000, '2024-03-10');

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM orders;

-- SELECTING EMPLOYEES HAVING SALARY GREATER THAN 50000
SELECT * FROM employees 
WHERE
salary>50000;

-- SELECTING EMPLOYEES HAVING DEPARTMENT ID = 2(SALES)
SELECT * FROM employees
WHERE dept_id = 2;

-- SUM AND AVERAGE OF SALARY
SELECT sum(salary) AS Total_Salary FROM employees;
SELECT avg(salary) AS Avg_Salary FROM employees;

-- JOINING EMPOYEE AND DEPARTMENT NAME 
SELECT e.name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;

-- JOINING ORDERS WITH EMPLOYEE NAME
SELECT o.order_id, e.name
FROM orders o
INNER JOIN employees e
ON o.emp_id = e.emp_id;

-- TOTAL SALES PER EMPLOYEE
SELECT e.name, 
SUM(o.order_amount) AS total_sales
FROM employees e
JOIN orders o
ON e.emp_id = o.emp_id
GROUP BY e.name;


-- TOP PERFORMER
SELECT e.name, SUM(o.order_amount) AS total_sales
FROM employees e
JOIN orders o
ON e.emp_id = o.emp_id
GROUP BY e.name
ORDER BY total_sales DESC
LIMIT 1;

-- MONTHLY SALES
SELECT 
    MONTHNAME(order_date) AS month,
    SUM(order_amount) AS total_sales
FROM orders
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);

-- COUNT OF EMPLOYEES IN EACH DEPARTMENT
SELECT d.dept_name,
COUNT(e.emp_id) As Total_employees
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- EMPLOYEES ABOVE AVERAGE SALARY
SELECT * FROM Employees WHERE salary > (SELECT AVG(salary) FROM employees);

-- RANK EMPLOYEES BY SALES
SELECT 
    e.name,
    SUM(o.order_amount) AS total_sales,
    RANK() OVER (ORDER BY SUM(o.order_amount) DESC) AS rank_no
FROM employees e
JOIN orders o
ON e.emp_id = o.emp_id
GROUP BY e.name;