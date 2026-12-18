CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50),
    experience INT
);


INSERT INTO Employees VALUES
(101, 'Kajal', 22, 'IT', 25000, 'Nashik', 1),
(102, 'Priya', 24, 'HR', 30000, 'Pune', 2),
(103, 'Rahul', 25, 'IT', 40000, 'Mumbai', 3),
(104, 'Sneha', 23, 'Finance', 35000, 'Nashik', 2),
(105, 'Amit', 26, 'HR', 28000, 'Pune', 4),
(106, 'Neha', 22, 'IT', 45000, 'Mumbai', 2),
(107, 'Rohan', 27, 'Finance', 50000, 'Pune', 5),
(108, 'Pooja', 24, 'Marketing', 32000, 'Nashik', 3),
(109, 'Vikas', 28, 'IT', 55000, 'Delhi', 6),
(110, 'Anjali', 23, 'Marketing', 38000, 'Mumbai', 2),
(111, 'Suresh', 30, 'HR', 42000, 'Delhi', 7),
(112, 'Meena', 25, 'Finance', 48000, 'Pune', 4),
(113, 'Kiran', 26, 'IT', 60000, 'Nashik', 5),
(114, 'Riya', 21, 'HR', 22000, 'Mumbai', 1),
(115, 'Arjun', 29, 'Marketing', 52000, 'Delhi', 6);

SELECT * FROM Employees;


--1.Display only employee names and salaries.
SELECT emp_name , salary FROM Employees;

--2.Display employees working in the IT department.
SELECT * FROM Employees
WHERE department = 'IT';

--3.Display employees whose age is greater than 25
SELECT * FROM Employees
WHERE age > 25;

--4.Display employees living in Pune.
SELECT * FROM Employees
WHERE city = 'Pune';

--5.Display employees whose salary is greater than 40000.
SELECT * FROM Employees
WHERE salary > 40000;

--6.Display employees having 3 or more years of experience.
SELECT * FROM Employees
WHERE experience >= 3; 

--7.Display employees working in HR or Finance departments.
SELECT * FROM Employees
WHERE department = 'HR' OR department = 'Finance';


--Level 2 – ORDER BY and LIMIT

--1.Display all employees in ascending order of salary.
SELECT * FROM Employees
ORDER BY salary ASC;

--2.Display all employees in descending order of age
SELECT * FROM Employees
ORDER BY age ASC;

--3.Display the top 5 highest-paid employees.
SELECT * FROM Employees
ORDER BY salary DESC
LIMIT 5;

--4.Find the employee with the lowest salary.
SELECT * FROM Employees
ORDER BY salary ASC
LIMIT 1;

--5.Display the top 3 most experienced employees.
SELECT * FROM Employees
ORDER BY experience DESC
LIMIT 3;