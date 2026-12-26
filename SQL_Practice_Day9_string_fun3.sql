--PostgreSQL String Functions – LEFT() and RIGHT()


--1. LEFT() Function
--Definition: The LEFT() function is used to extract a specified number of characters from the left side (beginning) of a string.

--SYNTAX
--LEFT(string, number_of_characters);



CREATE DATABASE left_right_practice;


CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50),
    department VARCHAR(50),
    email VARCHAR(100),
    salary INT
);


INSERT INTO employees VALUES
(1, 'Kajal', 'Avhad', 'Nashik', 'IT', 'kajal@gmail.com', 30000),
(2, 'Priya', 'Sharma', 'Pune', 'HR', 'priya@gmail.com', 35000),
(3, 'Rahul', 'Patil', 'Mumbai', 'IT', 'rahul@gmail.com', 40000),
(4, 'Sneha', 'Joshi', 'Delhi', 'Sales', 'sneha@gmail.com', 28000),
(5, 'Amit', 'Deshmukh', 'Nagpur', 'Finance', 'amit@gmail.com', 45000),
(6, 'Neha', 'More', 'Nashik', 'HR', 'neha@gmail.com', 32000),
(7, 'Rohit', 'Pawar', 'Pune', 'IT', 'rohit@gmail.com', 38000),
(8, 'Pooja', 'Kulkarni', 'Mumbai', 'Sales', 'pooja@gmail.com', 29000),
(9, 'Akash', 'Shinde', 'Delhi', 'Finance', 'akash@gmail.com', 42000),
(10, 'Meera', 'Kadam', 'Nagpur', 'HR', 'meera@gmail.com', 33000);


SELECT * FROM employees;



--LEFT() – Practice Questions


--1.Display the first 2 characters of each employee's first_name.

SELECT LEFT(first_name,2) FROM employees;

--2.Display the first 3 characters of each employee's last_name.

SELECT LEFT(last_name,3) FROM employees;

--3.Display the first 4 characters of each employee's city.

SELECT LEFT(city,4) FROM employees;

--4.Display the first 5 characters of each employee's email.

SELECT LEFT(email,5) FROM employees;

--5.Display first_name and its first 3 characters together.

SELECT first_name,LEFT(first_name,3) FROM employees;

--6.Display employees whose first name starts with 'K'.

SELECT * FROM employees WHERE LEFT(first_name, 1) = 'K';

--7.Display the first 2 characters of each employee's department.

SELECT LEFT(department,2) FROM employees;

--8.Display the first 4 characters of each employee's email.

SELECT LEFT(email,4) FROM employees;

--9.Display the first 3 characters of the full name.

SELECT LEFT(CONCAT(first_name, ' ', last_name), 3) AS first_3_characters FROM employees;

--10.Display the first 2 characters of each employee's city for employees working in the IT department.

SELECT LEFT(city,2) from employees where department = 'IT';



--RIGHT() – Practice Questions



--1.Display the last 2 characters of each employee's first_name.

SELECT RIGHT(first_name,2) from employees;

--2.Display the last 3 characters of each employee's last_name.

select right(last_name,3) from employees;

--3.Display the last 4 characters of each employee's city.

select right(city,4) from employees;

--5.Display first_name and its last 3 characters together.

select right(first_name,3) from employees;

--6.Display the last 2 characters of each employee's department.

select right(department,2) from employees;

--7.Display the last 4 characters of each employee's email.

select right(email,4) from employees;

--8.Display the last 3 characters of the full name.

select right(CONCAT(first_name,' ',last_name),3) AS full_name from employees;

--9.Display the last 2 characters of each employee's city for employees working in the HR department.

select right(city,2) from employees where department = 'HR';

--10.Display the last 3 characters of each employee's first name whose salary is greater than 30,000.

select right(first_name,3) from employees where salary > 30000;