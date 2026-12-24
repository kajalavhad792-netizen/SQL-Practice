CREATE DATABASE string_practice;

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
(1, 'Kajal', 'Avhad', 'Nashik', 'IT', 'kajal@gmail.com', 35000),
(2, 'Priya', 'Sharma', 'Pune', 'HR', 'priya@gmail.com', 40000),
(3, 'Rahul', 'Patil', 'Mumbai', 'Sales', 'rahul@gmail.com', 30000),
(4, 'Sneha', 'Joshi', 'Nashik', 'IT', 'sneha@gmail.com', 45000),
(5, 'Amit', 'Deshmukh', 'Pune', 'Finance', 'amit@gmail.com', 38000),
(6, 'Neha', 'Kulkarni', 'Mumbai', 'HR', 'neha@gmail.com', 42000),
(7, 'Rohit', 'More', 'Nashik', 'Sales', 'rohit@gmail.com', 32000),
(8, 'Pooja', 'Shinde', 'Pune', 'IT', 'pooja@gmail.com', 50000),
(9, 'Akash', 'Pawar', 'Mumbai', 'Finance', 'akash@gmail.com', 36000),
(10, 'Riya', 'Patil', 'Nashik', 'HR', 'riya@gmail.com', 41000);

SELECT * FROM employees;



--1.CONCAT() – Practice Questions


--1.Display first_name and last_name together as full_name.

SELECT CONCAT(first_name,last_name) AS fullname FROM employees;

--2.Display first_name and city together.

SELECT CONCAT(first_name,' ',city) AS full_details FROM employees;

--3.Display first_name and department with a space between them.

SELECT CONCAT(first_name,' ',department) AS with_dept FROM employees;

--4.Display first_name, last_name and email together.

SELECT CONCAT(first_name,last_name,email) AS mail FROM employees;

--5.Display employee name with ' works in ' followed by department.

SELECT CONCAT(first_name,' works in ',department) AS work_dept FROM employees;

--6.Display employee name with ' lives in ' followed by city.

SELECT CONCAT(first_name,' lives in ',city) AS city FROM employees;

--7.Display first_name and salary together.

SELECT CONCAT(first_name,' ',salary) AS fsal FROM employees;

--8.Display employee name with ' earns ' followed by salary.

SELECT CONCAT(first_name,' earns ',salary) AS earn FROM employees;

--9.Display first_name, last_name and city together with spaces.

SELECT CONCAT(first_name,' ',last_name,' ',city) AS info_all FROM employees;

--10.Display employee details in this format: Employee: Kajal | Department: IT.

SELECT CONCAT('Employee: ', first_name, ' | Department: ', department) AS employee_details FROM employees;



---2.Practice Questions – SUBSTRING()


--1.Display the first 3 characters of every employee's first_name.

SELECT SUBSTRING(first_name,1,3) FROM employees;

--2.Display the first 4 characters of every employee's last_name.

SELECT SUBSTRING(last_name,1,4)AS las FROM employees;

--3.Extract the first 2 characters from every employee's city.

SELECT SUBSTRING(city,1,2) AS emp FROM employees;

--4.Display the last 3 characters of every employee's first_name.

SELECT SUBSTRING(first_name,3) FROM employees;

--5.Extract 3 characters from first_name, starting from position 2

SELECT SUBSTRING(first_name,2,3) FROM employees;

--6.Display the first 5 characters of every employee's email.

SELECT SUBSTRING(email,1,5) FROM employees;

--7.Extract 4 characters from email, starting from position 7.

SELECT SUBSTRING(email,7,4) FROM employees;

--8.Display the first 3 characters of every employee's department.

SELECT SUBSTRING(department,1,3) FROM employees;

--9.Extract 2 characters from last_name, starting from position 3.

SELECT SUBSTRING(last_name,1,3) FROM employees;

--10.Display the first 4 characters of every employee's city as city_short.

SELECT SUBSTRING(city,4) AS city_short FROM employees;



--3.2. REPLACE() – Practice Questions


--1.Replace a with @ in every employee's first_name.

SELECT REPLACE(first_name,'a','@') AS updated_name FROM employees;

--2.Replace i with 1 in every employee's first_name.

SELECT REPLACE(first_name,'i','1') AS updated_name FROM employees;

--3.Replace Nashik with Pune in the city column.

SELECT REPLACE(city,'Nashik','Pune') AS updated_city FROM employees;

--4.Replace gmail.com with yahoo.com in every employee's email.

SELECT REPLACE(email,'gmail.com','yahoo.com') AS updated_mail FROM employees;

--5.Replace a with A in every employee's last_name.

SELECT REPLACE(last_name,'a','A') AS updated_last_name FROM employees;

--6.Replace IT with Information Technology in the department column.

SELECT REPLACE(department,'IT','Information Technology') AS updated_depart FROM employees;

--7.Replace o with 0 in every employee's first_name.

SELECT REPLACE(first_name,'o','0') AS updated_last FROM employees;

--8.Replace Pune with Mumbai in the city column.

SELECT REPLACE(city,'Pune','Mumbai') AS updated_col FROM employees;

--9.Replace com with in in every employee's email.

SELECT REPLACE(email,'com','in') AS updated_mail FROM employees;

--10.Replace e with * in every employee's first_name.

SELECT REPLACE(first_name,'e','*') AS updated FROM employees;
