/*Question 1 : Explain the fundamental differences between DDL, DML, and DQL commands in SQL. Provide one example for each type of command.
Ans :  In SQL, commands are divided into different categories based on what they do with the sdatabase.
1. DDL (Data Definition Language)
DDL commands are used to define or modify the structure of the database such as tables, schemas, and indexes.
Purpose: Create, alter, or delete database objects.
Common Commands: CREATE, ALTER, DROP, TRUNCATE
Example:
CREATE TABLE Students (
    ID INT,
    Name VARCHAR(50),
    Age INT
);
2. DML (Data Manipulation Language)
DML commands are used to insert, update, or delete data inside tables.
Purpose: Modify the data stored in database tables.
Common Commands: INSERT, UPDATE, DELETE
Example:
INSERT INTO Students (ID, Name, Age)
VALUES (1, 'Rahul', 20);
This command adds a new record to the students table.
3. DQL (Data Query Language)
DQL commands are used to retrieve data from the database.
Purpose: Fetch or query data from tables.
Main Command: SELECT
Example:
SELECT * FROM Students;

Question 2 : What is the purpose of SQL constraints? Name and describe three common types of constraints, providing a simple scenario where each would be useful.
Ams : SQL Constraints are rules applied to table columns to ensure the accuracy, reliability, and integrity of data in a database. They prevent invalid data from being inserted into the table.
1. NOT NULL Constraint
This constraint ensures that a column cannot have a NULL (empty) value.
Scenario:
In a Students table, the Name column should always contain a value because every student must have a name.
Example:
CREATE TABLE Students (
    ID INT,
    Name VARCHAR(50) NOT NULL
);
2. UNIQUE Constraint
This constraint ensures that all values in a column are different. No duplicate values are allowed.
Scenario:
In a Users table, the Email column must be unique because two users cannot have the same email address.
Example:
CREATE TABLE Users (
    ID INT,
    Email VARCHAR(100) UNIQUE
);
3. PRIMARY KEY Constraint
This constraint uniquely identifies each record in a table. A primary key cannot contain NULL values and must be unique.
Scenario:
In a Students table, StudentID can be used as a primary key so each student has a unique identification number.
Example:
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50)
);
Question 4 : What is a Common Table Expression (CTE) in SQL, and what are its main benefits? Provide a simple SQL example demonstrating its usage.
Ans : Common Table Expression (CTE) in SQL
A Common Table Expression (CTE) is a temporary result set that is defined within a SQL query using the WITH clause. It allows you to create a temporary named result that can be referenced within the main query.
CTEs exist only during the execution of the query and are not stored permanently in the database.
Main Benefits of CTE
1.	Improves Readability
Complex queries become easier to read and understand.
2.	Simplifies Complex Queries
You can break a large query into smaller logical parts.
3.	Reusability
The result of the CTE can be referenced multiple times in the same query.
4.	Supports Recursive Queries
Useful for hierarchical data like employee-manager relationships.
Simple SQL Example
Suppose we have an Employees table and we want to find employees whose salary is greater than the average salary.
WITH AvgSalary AS (
    SELECT AVG(Salary) AS AverageSalary
    FROM Employees
)
SELECT Name, Salary
FROM Employees
WHERE Salary > (SELECT AverageSalary FROM AvgSalary);
Question 5 : Describe the concept of SQL Normalization and its primary goals. Briefly explain the first three normal forms (1NF, 2NF, 3NF)
Ans : First Normal Form (1NF)
A table is in 1NF if:
•	Each column contains atomic (indivisible) values.
•	Each record is unique.
•	There are no repeating groups or multiple values in a single column.
Example:
Instead of storing multiple phone numbers in one column, each phone number should be stored in separate rows.
Second Normal Form (2NF)
A table is in 2NF if:
•	It is already in 1NF.
•	All non-key attributes depend on the entire primary key, not just part of it.
Example:
If a table has a composite key (StudentID, CourseID), attributes like StudentName should depend only on StudentID, so it should be placed in a separate table.
Third Normal Form (3NF)
A table is in 3NF if:
•	It is already in 2NF.
•	There are no transitive dependencies, meaning non-key attributes should not depend on other non-key attributes.
Example:
If a table contains StudentID, DepartmentID, and DepartmentName, the DepartmentName should be stored in a separate Department table.
*/

##Explain the difference between LIMIT and OFFSET clauses in SQL. How
##would you use them together to retrieve the third page of results, assuming each page
##has 10 records?
 use world;
SELECT * FROM City;
SELECT * FROM City
LIMIT 10 OFFSET 0;
SELECT * FROM City
LIMIT 10 OFFSET 10;
SELECT * FROM City
LIMIT 10 OFFSET 20;

CREATE DATABASE ECommerceDB;
use ECommerceDB;
CREATE TABLE Categories 
(CategoryID INT PRIMARY KEY,
CategoryName VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL UNIQUE,
    CategoryID INT,
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Categories (CategoryID, CategoryName) VALUES(1, 'Electronics'),(2, 'Books'),(3, 'Home Goods'),(4, 'Apparel');

INSERT INTO Products (ProductID, ProductName, CategoryID, Price, StockQuantity)
VALUES
(101, 'Laptop Pro', 1, 1200.00, 50),
(102, 'SQL Handbook', 2, 45.50, 200),
(103, 'Smart Speaker', 1, 99.99, 150),
(104, 'Coffee Maker', 3, 75.00, 80),
(105, 'Novel : The Great SQL', 2, 25.00, 120),
(106, 'Wireless Earbuds', 1, 150.00, 100),
(107, 'Blender X', 3, 120.00, 60),
(108, 'T-Shirt Casual', 4, 20.00, 300);

INSERT INTO Customers (CustomerID, CustomerName, Email, JoinDate)
VALUES
(1, 'Alice Wonderland', 'alice@example.com', '2023-01-10'),
(2, 'Bob the Builder', 'bob@example.com', '2022-11-25'),
(3, 'Charlie Chaplin', 'charlie@example.com', '2023-03-01'),
(4, 'Diana Prince', 'diana@example.com', '2021-04-26');

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(1001, 1, '2023-04-26', 1245.50),
(1002, 2, '2023-10-12', 99.99),
(1003, 1, '2023-07-01', 145.00),
(1004, 3, '2023-01-14', 150.00),
(1005, 2, '2023-09-24', 120.00),
(1006, 1, '2023-06-19', 20.00);

#Question 7 : Generate a report showing CustomerName, Email, and the
#TotalNumberofOrders for each customer. Include customers who have not placed
#any orders, in which case their TotalNumberofOrders should be 0. Order the results
#by CustomerName.
SELECT 
    c.CustomerName,
    c.Email,
    COUNT(o.OrderID) AS TotalNumberOfOrders
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName, c.Email
ORDER BY c.CustomerName;

#Question 8 : Retrieve Product Information with Category: Write a SQL query to
#display the ProductName, Price, StockQuantity, and CategoryName for all
#products. Order the results by CategoryName and then ProductName alphabetically

SELECT 
    p.ProductName,
    p.Price,
    p.StockQuantity,
    c.CategoryName
FROM Products p
JOIN Categories c
ON p.CategoryID = c.CategoryID
ORDER BY c.CategoryName, p.ProductName;

#Question 9 : Write a SQL query that uses a Common Table Expression (CTE) and a
#Window Function (specifically ROW_NUMBER() or RANK()) to display the
#CategoryName, ProductName, and Price for the top 2 most expensive products in
#each CategoryName.

WITH RankedProducts AS (
    SELECT 
        c.CategoryName,
        p.ProductName,
        p.Price,
        ROW_NUMBER() OVER (
            PARTITION BY c.CategoryName 
            ORDER BY p.Price DESC
        ) AS RankNum
    FROM Products p
    JOIN Categories c
    ON p.CategoryID = c.CategoryID
)

SELECT 
    CategoryName,
    ProductName,
    Price
FROM RankedProducts
WHERE RankNum <= 2
ORDER BY CategoryName, Price DESC;

use sakila;
#Question 10 : You are hired as a data analyst by Sakila Video Rentals, a global movie
#rental company. The management team is looking to improve decision-making by
#analyzing existing customer, rental, and inventory data.
#Using the Sakila database, answer the following business questions to support key strategic initiatives.
-- Tasks & Questions:
-- 1. Identify the top 5 customers based on the total amount they’ve spent. Include customer
-- name, email, and total amount spent.

SELECT 
    c.first_name,
    c.last_name,
    c.email,
    SUM(p.amount) AS TotalAmountSpent
FROM customer c
JOIN payment p
ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
ORDER BY TotalAmountSpent DESC
LIMIT 5;

-- 2. Which 3 movie categories have the highest rental counts? Display the category name
-- and number of times movies from that category were rented.

SELECT 
    cat.name AS CategoryName,
    COUNT(r.rental_id) AS RentalCount
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film_category fc ON i.film_id = fc.film_id
JOIN category cat ON fc.category_id = cat.category_id
GROUP BY cat.name
ORDER BY RentalCount DESC
LIMIT 3;


-- 3. Calculate how many films are available at each store and how many of those have
-- never been rented.
SELECT 
    s.store_id,
    COUNT(i.inventory_id) AS TotalFilmsAvailable,
    SUM(CASE WHEN r.rental_id IS NULL THEN 1 ELSE 0 END) AS NeverRentedFilms
FROM store s
JOIN inventory i ON s.store_id = i.store_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY s.store_id;


-- 4. Show the total revenue per month for the year 2023 to analyze business seasonality.

SELECT 
    MONTH(payment_date) AS Month,
    SUM(amount) AS TotalRevenue
FROM payment
WHERE YEAR(payment_date) = 2023
GROUP BY MONTH(payment_date)
ORDER BY Month;

-- 5. Identify customers who have rented more than 10 times in the last 6 months.
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.rental_id) AS TotalRentals
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(r.rental_id) > 10


