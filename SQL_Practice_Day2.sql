CREATE DATABASE Library;

CREATE TABLE Books (
    book_id INT,
    book_name VARCHAR(100),
    author VARCHAR(50),
    category VARCHAR(50),
    price INT,
    quantity INT
);

INSERT INTO Books
VALUES
(1, 'Python Basics', 'John', 'Programming', 450, 10),
(2, 'Data Science', 'Smith', 'Technology', 600, 5),
(3, 'SQL Guide', 'David', 'Programming', 350, 8),
(4, 'Machine Learning', 'Robert', 'Technology', 750, 4),
(5, 'English Grammar', 'James', 'Education', 250, 12),
(6, 'Python Advanced', 'John', 'Programming', 550, 6),
(7, 'Statistics', 'William', 'Education', 400, 7),
(8, 'AI Fundamentals', 'David', 'Technology', 800, 3),
(9, 'Web Development', 'Martin', 'Programming', 500, 9),
(10, 'Database Systems', 'Smith', 'Technology', 650, 5);

SELECT * FROM Books;

--Level 1 – Basic CRUD

--1.Display all records from the Books table.

SELECT * FROM Books;

--2.Display only book names.
SELECT book_name FROM Books;

--3.Display book names and their prices.
SELECT book_name , price FROM Books;

--4.Find all books written by John.
SELECT * FROM Books
WHERE author = 'John';

--5.Find all books belonging to the Programming category.
SELECT * FROM Books
WHERE
category = 'Programming';

--6.Find books whose price is greater than 500.
SELECT * FROM Books
WHERE
price > 500;

--7.Find books whose quantity is less than 6.
SELECT * FROM Books
WHERE 
quantity < 6;

--8.Find books written by David.
SELECT * FROM Books
WHERE 
author = 'David';

--9.Display books whose price is equal to 400.
SELECT * FROM Books
WHERE
price = 400;

--10.Find books belonging to the Education category.
SELECT * FROM Books
WHERE 
category = 'Education';


--Level 2 – Filtering Operations


--1.Find books whose price is greater than 400 and quantity is greater than 5.
SELECT * FROM Books
WHERE 
price > 400 AND quantity > 5;

--2.Find books belonging to Programming or Technology categories
SELECT * FROM Books
WHERE
category = 'Programming' OR category = 'Technology';

--3.Find books whose price is between 300 and 600.
SELECT * FROM Books
WHERE 
price BETWEEN 300 AND 600;

--4.Find books that are not in the Education category.
SELECT * FROM Books
WHERE 
category != 'Education';

--5.Find books whose quantity is greater than or equal to 8.
SELECT * FROM Books
WHERE
quantity >= 8;

--6.Find books written by Smith or John.
SELECT * FROM Books
WHERE 
author = 'Smith'OR author = 'John';

--7.Find books whose price is less than 500 and quantity is greater than 5.
SELECT * FROM Books
WHERE
price < 500 AND quantity > 5;

--8.Find books that do not belong to Programming.
SELECT * FROM Books
WHERE 
category != 'Programming';

--9.Find books whose price is not equal to 450.
SELECT * FROM Books
WHERE 
price != 450;

--10.Find books belonging to Technology and having a price greater than 600.
SELECT * FROM Books
WHERE
category = 'Technology' AND price > 600;


--Level 3 – UPDATE Operations


--1.Update the price of Python Basics to 500.
UPDATE Books
SET price = 500
WHERE book_name = 'Python Basics';
SELECT * FROM Books

--2.Change the author of SQL Guide to Michael.
UPDATE Books
SET author = 'Michael'
WHERE book_name = 'SQL Guide';
SELECT * FROM Books

--3.Update the quantity of Data Science to 10.
UPDATE Books
SET quantity = 10
WHERE book_name = 'Data Science';
SELECT * FROM Books

--4. Change the category of English Grammar to General Knowledge.
UPDATE Books
SET category = 'General Knowledge'
WHERE book_name = 'English Grammer';
SELECT * FROM Books

--5.Increase the price of all Programming books to 600.
UPDATE Books
SET price = 600
WHERE category = 'Programming';
SELECT * FROM Books;


--Level 4 – DELETE Operations


--1.Delete the book whose book_id is 10.
DELETE FROM Books
WHERE book_id = 10;
SELECT * FROM Books;

--2.Delete all books written by John.
DELETE FROM Books
WHERE author = 'John';
SELECT * FROM Books;

--3.Delete books whose price is less than 300.
DELETE FROM Books
WHERE price < 300;
SELECT * FROM Books;

--4.Delete books belonging to the Education category.
DELETE FROM Books
WHERE category = 'Education';
SELECT * FROM Books;

--5.Delete the book named AI Fundamentals.
DELETE FROM Books
WHERE book_name = 'AI Fundamentals';
SELECT * FROM Books;


