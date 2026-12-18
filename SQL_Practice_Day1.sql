CREATE TABLE Employee(
emp_id INT,
emp_name VARCHAR(50),
age INT,
salary INT,
department VARCHAR(50),
city VARCHAR(50)
);

INSERT INTO Employee
VALUES
(1,'kajal',21,10000,'comp','sinnar'),
(2,'sejal',18,20000,'IT','dodi'),
(3,'sahil',16,30000,'ECE','dapur'),
(4,'nikhil',22,40000,'chem','nandur'),
(5,'sagar',25,50000,'mech','nagar');

SELECT * FROM Employee;

--Display only employee names
SELECT emp_name FROM Employee;

--Display employee names and their salaries.
SELECT emp_name , salary FROM Employee;

--Display employees who belong to the IT department.
SELECT * FROM Employee
WHERE 
department = 'IT';

--Display employees who live in dapur.
SELECT * FROM Employee
WHERE 
city = 'dapur';

--Find employees whose salary is greater than 30,000.
SELECT * FROM Employee
WHERE
salary > 30000;

--Find employees whose age is equal to 22.
SELECT * FROM Employee
WHERE 
age = 22;

--8. Display employees whose salary is less than 35,000.
SELECT * FROM Employee
WHERE
salary < 35000;

--9. Display employees who belong to the ECE department.
SELECT * FROM Employee
WHERE
department = 'ECE';

--10. Display employees whose city is nagar.
SELECT * FROM Employee
WHERE
city = 'nagar';

--11.Find employees whose salary is greater than 30,000 and age is greater than 23.
SELECT * FROM Employee
WHERE
salary > 30000 AND age > 23

--12.Find employees who belong to IT or HR departments.
SELECT * FROM Employee
WHERE 
department = 'IT' OR department = 'ECE';

-- with IN 
SELECT * FROM Employee
WHERE 
department IN ('IT','ECE');

--UPDATE Questions

--1.Update Kajal's salary to 30,000
UPDATE Employee
SET salary = 30000
WHERE emp_id = 1; 
SELECT * FROM Employee;

--2.Change Priya's city from  to Nashik.
UPDATE Employee
SET city = 'nashik'
WHERE city = 'dodi';
SELECT * FROM Employee;

--3.Increase sagar's salary to 45,000.
UPDATE Employee
SET salary = 45000
WHERE emp_name = 'sagar';
SELECT * FROM Employee;

--4.Change the department of nikhil to IT.
UPDATE Employee
SET department = 'IT'
WHERE emp_name = 'nikhil';
SELECT * FROM Employee;

--5.Update all IT employees' salary to 40,000.
UPDATE Employee
SET salary = 40000
WHERE department = 'IT';
SELECT * FROM Employee;

--DELETE Qustions

--1.Delete the employee whose emp_id is 3.
DELETE FROM Employee
WHERE emp_id = 3;
SELECT * FROM Employee;

--2.Delete employees who belong to the chem department.
DELETE FROM Employee
WHERE department = 'mech';
SELECT * FROM Employee;

--3.Delete employees whose salary is less than 25,000.
DELETE FROM Employee
WHERE salary < 25000;
SELECT * FROM Employee;

--4.Delete the employee named kajal.
DELETE FROM Employee
WHERE emp_name = 'kajal';
SELECT * FROM Employee;

--5.Delete all employees from the Nashik city.
DELETE FROM Employee
WHERE city = 'nashik';
SELECT * FROM Employee;

