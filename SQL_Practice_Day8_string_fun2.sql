CREATE DATABASE string_function_practice;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100),
    department VARCHAR(50)
);

INSERT INTO customers VALUES
(1, 'Kajal', 'Avhad', 'Nashik', 'Kajal@gmail.com', 'IT'),
(2, 'PRIYA', 'Sharma', 'Pune', 'PRIYA@gmail.com', 'HR'),
(3, 'rahul', 'Patil', 'Mumbai', 'rahul@gmail.com', 'Sales'),
(4, 'Sneha', 'Jadhav', 'Nashik', 'sneha@gmail.com', 'IT'),
(5, 'AMIT', 'Kumar', 'Delhi', 'AMIT@gmail.com', 'Finance'),
(6, 'neha', 'More', 'Pune', 'neha@gmail.com', 'HR'),
(7, 'Rohit', 'Deshmukh', 'Nagpur', 'rohit@gmail.com', 'Sales'),
(8, 'POOJA', 'Shinde', 'Mumbai', 'POOJA@gmail.com', 'IT'),
(9, 'ankit', 'Verma', 'Delhi', 'ankit@gmail.com', 'Finance'),
(10, 'Meena', 'Joshi', 'Nashik', 'meena@gmail.com', 'HR');

SELECT * FROM customers;


--Practice Questions:


--UPPER
--UPPER() converts lowercase letters into uppercase.


--1.Display all customers' first names in uppercase.

SELECT UPPER(first_name) FROM customers;

--2.Display all customers' last names in uppercase.

SELECT UPPER(last_name) FROM customers;

--3.Display first_name and its uppercase value together.

SELECT first_name,UPPER(first_name) AS upper_case FROM customers;

--4.Display city names in uppercase.

SELECT UPPER(city) FROM customers;

--5.Display email addresses in uppercase.

SELECT UPPER(email) FROM customers;

--6.Display first_name and last_name in uppercase.

SELECT UPPER(CONCAT(first_name,' ',last_name)) FROM customers; 

--7.Display customers whose first name is 'Kajal' in uppercase.

SELECT UPPER(first_name) FROM customers WHERE first_name = 'kajal';

--8.Display first_name and department in uppercase.

SELECT UPPER(CONCAT(first_name,' ',department)) AS name_dept FROM customers;

--9.Display customer_id and full name in uppercase.

SELECT customer_id,UPPER(CONCAT(first_name,' ',last_name)) AS full_name FROM customers;

--10.Display full customer names in uppercase using CONCAT().

SELECT UPPER(CONCAT(first_name,' ',last_name)) AS full_name FROM customers;



---LOWER() Questions
--LOWER() converts uppercase letters into lowercase.


--1.Display all customers' first names in lowercase.

SELECT LOWER(first_name) FROM customers;

--2.Display all customers' last names in lowercase.

SELECT LOWER(last_name) FROM customers;

--3.Display first_name and its lowercase value together.

SELECT LOWER(CONCAT(first_name,' ',last_name)) AS full_name FROM customers;

--4.Display city names in lowercase.

SELECT LOWER(city) FROM customers;

--5.Display email addresses in lowercase.

SELECT LOWER(email) FROM customers;

--6.Display first_name and last_name in lowercase.

SELECT LOWER(CONCAT(first_name,' ',last_name)) AS full_name FROM customers;

--7.Display full customer names in lowercase using CONCAT().

SELECT LOWER(CONCAT(first_name,' ',last_name)) AS full_name FROM customers;

--8.Display department names in lowercase.

SELECT LOWER(department) FROM customers;

--9.Display first_name and city in lowercase.

SELECT LOWER(CONCAT(first_name,' ',city)) AS city_name FROM customers;

--10.Display customer_id and full name in lowercase.

SELECT LOWER(CONCAT(customer_id,' ',first_name)) AS id_name FROM customers;


--Mixed Practice Questions


--1.Display first_name in uppercase and last_name in lowercase.

SELECT 
UPPER(first_name) AS upp,
LOWER(last_name) AS low
FROM customers;

--2.Display city in uppercase and department in lowercase.

SELECT 
UPPER(city) AS upp,
LOWER(department) AS low
FROM customers;

--3.Display full name in uppercase and email in lowercase.

SELECT 
UPPER(CONCAT(first_name,' ',last_name)) AS full_name,
LOWER(email) AS low
FROM customers;

--4.Display first_name in lowercase and email in uppercase

SELECT 
UPPER(email) AS upp,
LOWER(first_name) AS low
FROM customers;

--5.Display all customer details with first_name uppercase and city lowercase.

SELECT 
    customer_id,
    UPPER(first_name) AS first_name,
    last_name,
    LOWER(city) AS city
FROM customers;

