CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    city VARCHAR(50),
    salary INT,
    gender VARCHAR(10)
);

INSERT INTO employees VALUES
(1, 'Amit', 'IT', 'Pune', 40000, 'Male'),
(2, 'Priya', 'HR', 'Mumbai', 35000, 'Female'),
(3, 'Rahul', 'IT', 'Pune', 50000, 'Male'),
(4, 'Sneha', 'HR', 'Nashik', 45000, 'Female'),
(5, 'Kajal', 'IT', 'Mumbai', 55000, 'Female'),
(6, 'Rohit', 'Sales', 'Pune', 30000, 'Male'),
(7, 'Neha', 'Sales', 'Mumbai', 32000, 'Female'),
(8, 'Pooja', 'IT', 'Nashik', 60000, 'Female'),
(9, 'Akash', 'HR', 'Pune', 38000, 'Male'),
(10, 'Riya', 'Sales', 'Nashik', 42000, 'Female');

SELECT * FROM employees;

--Level 1 – Basic

--1.Display the total number of employees in each department.

SELECT department , COUNT(emp_id)FROM employees GROUP BY department;

--2.Find the average salary of each department.

SELECT department , AVG(salary)FROM employees GROUP BY department;

--3.Find the maximum salary in each department.

SELECT department , MAX(salary)FROM employees GROUP BY department;

--4.Find the minimum salary in each department.

SELECT department , MIN (salary)FROM employees GROUP BY department;

--5.Calculate the total salary paid by each department.

SELECT department , SUM (salary)AS total_salary FROM employees GROUP BY department;

--6.Count the number of employees in each city.

SELECT city , COUNT(emp_id)AS total_employees FROM employees GROUP BY city;

--7.Display the number of male and female employees.

SELECT gender , COUNT(gender)AS total_employees FROM employees GROUP BY gender;


--Level 2 – Intermediate 

--1.Find the average salary in each city.

SELECT city , AVG (salary) AS total_salary FROM employees GROUP BY city;

--2.Find the total number of employees in each department and city.

SELECT department,city,COUNT(emp_id)AS total_number FROM employees GROUP BY department,city;

--3.Display the total salary of male and female employees.

SELECT gender ,SUM(salary)AS total_salary FROM employees GROUP BY gender;

--4.Find the maximum salary in each city.

SELECT city , MAX(salary) AS max_salary FROM employees GROUP BY city;

--5.Find the average salary of male and female employees in each department.

SELECT gender,department, AVG(salary) AS avg_salary FROM employees GROUP BY gender,department;

--6.Count employees in each department whose salary is greater than 35,000.

SELECT department , COUNT(emp_id) AS total_employees FROM employees WHERE salary > 35000 GROUP BY department;


--Level 3 – Interview Level

--1.Display departments having more than 2 employees.

SELECT department,COUNT(emp_id) AS more_then FROM employees GROUP BY department HAVING COUNT(emp_id)>2;

--2.Display departments where the average salary is greater than 40,000.

SELECT department , AVG(salary) AS avg_salary FROM employees GROUP BY department HAVING AVG(salary) > 40000;

--3.Find cities where the total salary is greater than 1,00,000.

SELECT city,SUM(salary) AS total_salary FROM employees GROUP BY city HAVING SUM(salary) > 100000;

--4.Display departments having a maximum salary greater than 50,000.

SELECT department, MAX(salary) AS maximum_salary FROM employees GROUP BY department HAVING MAX(salary) > 50000;

--5.Find departments where the number of female employees is greater than 1.

SELECT department, COUNT(emp_id) AS female_employees FROM employees WHERE gender = 'Female' GROUP BY department HAVING COUNT(emp_id) > 1;