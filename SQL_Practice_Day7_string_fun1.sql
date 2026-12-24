CREATE DATABASE reverse_practice;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100),
    department VARCHAR(50)
);

INSERT INTO employees VALUES
(1, 'Kajal', 'Avhad', 'Nashik', 'kajal@gmail.com', 'IT'),
(2, 'Priya', 'Sharma', 'Pune', 'priya@gmail.com', 'HR'),
(3, 'Rahul', 'Patil', 'Mumbai', 'rahul@gmail.com', 'Sales'),
(4, 'Sneha', 'Joshi', 'Nashik', 'sneha@gmail.com', 'IT'),
(5, 'Amit', 'Deshmukh', 'Pune', 'amit@gmail.com', 'Finance'),
(6, 'Neha', 'More', 'Mumbai', 'neha@gmail.com', 'HR'),
(7, 'Rohan', 'Pawar', 'Nashik', 'rohan@gmail.com', 'Sales'),
(8, 'Pooja', 'Kadam', 'Pune', 'pooja@gmail.com', 'IT');

SELECT * FROM employees;



--Step 4: REVERSE() Function Questions

--Basic Level

--1.Display the reverse of every employee's first_name.

SELECT REVERSE(first_name) FROM employees;

--2.Display the reverse of every employee's last_name

SELECT REVERSE(last_name) FROM employees;

--3.Display the reverse of every employee's city.

SELECT REVERSE(city) FROM employees;

--4.Display the reverse of every employee's email.

SELECT REVERSE(email) FROM employees;

--5.Display the reverse of every employee's department.

SELECT REVERSE(department) FROM employees;


--Intermediate Level

--1.Display first_name and its reversed value together.

SELECT first_name, REVERSE(first_name) AS revesre_value FROM employees;

--2.Display first_name and last_name in reverse.

SELECT 
REVERSE(first_name) AS reverse_firstname,
REVERSE(last_name) AS reverse_lastname
FROM employees;

--3.Display employee names in reverse order of characters.

SELECT REVERSE(first_name) AS reverse_name FROM employees;

--4.Display the reversed city name for employees whose department is IT.

SELECT city, REVERSE(city) AS reversed_city FROM employees WHERE department = 'IT';

--5.Display the reversed email for employees who belong to HR department.

SELECT email, REVERSE(email) AS reversed_email FROM employees WHERE department = 'HR';




--LENGTH() Function




CREATE DATABASE company_practice;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20)
);

INSERT INTO customers VALUES
(1, 'Kajal', 'Avhad', 'Sinnar', 'kajal@gmail.com', '9876543210'),
(2, 'Priya', 'Sharma', 'Nashik', 'priya123@gmail.com', '9876501234'),
(3, 'Rahul', 'Patil', 'Pune', 'rahul@gmail.com', '8765432109'),
(4, 'Sneha', 'Joshi', 'Mumbai', 'sneha45@gmail.com', '7654321098'),
(5, 'Amit', 'Deshmukh', 'Nagpur', 'amit@gmail.com', '9988776655'),
(6, 'Neha', 'Kulkarni', 'Nashik', 'neha@gmail.com', '8877665544'),
(7, 'Rohan', 'Shinde', 'Sinnar', 'rohan123@gmail.com', '7766554433'),
(8, 'Pooja', 'More', 'Pune', 'pooja@gmail.com', '6655443322');

SELECT * FROM customers;


--LENGTH() Function Questions


--1.Display the length of each customer's first name.

SELECT LENGTH(first_name) FROM customers;

--2.Display the first name and its length together.

SELECT first_name, LENGTH(first_name) AS len FROM customers;

--3.Display the length of each customer's last name.

SELECT LENGTH(last_name) FROM employees;

--4.Display the length of each customer's full name.

SELECT LENGTH(CONCAT(first_name,' ',last_name)) AS full_name FROM customers;

--5.Display customers whose first name length is greater than 4.

SELECT * FROM customers WHERE LENGTH(first_name) > 4;

--6.Display customers whose first name length is exactly 5.

SELECT * FROM customers WHERE LENGTH(first_name) = 5;

--7.Display customers whose last name length is less than 6.

SELECT * FROM customers WHERE LENGTH(last_name) < 6;

--8.Display the length of each customer's email.

SELECT LENGTH(email) AS len_email FROM customers;

--9.Display customers whose email length is greater than 15.

SELECT * FROM customers WHERE LENGTH(email) > 15;

--10.Display the length of each customer's city name.

SELECT LENGTH(city) FROM customers;

--11.Display customers whose city name length is exactly 5.

SELECT * FROM customers WHERE LENGTH(city) = 5;

--12.Display first_name, last_name and total name length together.

SELECT LENGTH(CONCAT(first_name,' ',last_name)) AS total_length FROM customers;