DROP DATABASE IF EXISTS DataTransformer;   
CREATE DATABASE DataTransformer;
USE DataTransformer;

CREATE TABLE Customers (
    CustomerID       INT PRIMARY KEY,
    FirstName        VARCHAR(50)  NOT NULL,
    LastName         VARCHAR(50)  NOT NULL,
    Email            VARCHAR(100) NOT NULL,
    RegistrationDate DATE         NOT NULL
);

CREATE TABLE Orders (
    OrderID     INT PRIMARY KEY,
    CustomerID  INT,                       
    OrderDate   DATE          NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName  VARCHAR(50)   NOT NULL,
    LastName   VARCHAR(50)   NOT NULL,
    Department VARCHAR(50)   NOT NULL,
    HireDate   DATE          NOT NULL,
    Salary     DECIMAL(10,2) NOT NULL
);


INSERT INTO Customers VALUES
(1, 'John',  'Doe',   'john.doe@email.com',       '2022-03-15'),
(2, 'Jane',  'Smith', 'jane.smith@email.com',     '2021-11-02'),
(3, 'Amit',  'Shah',  '  amit.shah@email.com  ',  '2023-01-10'),
(4, 'Priya', 'Patel', 'priya.patel@email.com',    '2023-05-22');  

INSERT INTO Orders VALUES
(101, 1,    '2023-07-01', 150.50),
(102, 2,    '2023-07-03', 200.75),
(103, 1,    '2023-08-12', 750.00),
(104, 3,    '2023-09-05', 1200.00),
(105, NULL, '2023-09-18', 90.00);                                

INSERT INTO Employees VALUES
(1, 'Mark',  'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee',     'HR',    '2021-03-20', 55000.00),
(3, 'Ravi',  'Mehta',   'IT',    '2019-06-10', 75000.00),
(4, 'Neha',  'Desai',   'Sales', '2022-08-01', 40000.00);


SELECT o.OrderID, o.OrderDate, o.TotalAmount,
       c.CustomerID, c.FirstName, c.LastName, c.Email
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT o.OrderID, o.OrderDate, o.TotalAmount,
       c.CustomerID, c.FirstName, c.LastName
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT CustomerID, FirstName, LastName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);

SELECT EmployeeID, FirstName, LastName, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

SELECT OrderID, OrderDate,
       YEAR(OrderDate)  AS OrderYear,
       MONTH(OrderDate) AS OrderMonth
FROM Orders;

SELECT OrderID, OrderDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder
FROM Orders;

SELECT OrderID,
       DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;

SELECT CustomerID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;

SELECT CustomerID, FirstName,
       REPLACE(FirstName, 'John', 'Jonathan') AS NewFirstName
FROM Customers;

SELECT CustomerID,
       UPPER(FirstName) AS FirstNameUpper,
       LOWER(LastName)  AS LastNameLower
FROM Customers;

SELECT CustomerID,
       TRIM(Email) AS CleanEmail
FROM Customers;

SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal
FROM Orders;

SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS AmountRank
FROM Orders;

SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10%'
           WHEN TotalAmount > 500  THEN '5%'
           ELSE 'No discount'
       END AS Discount,
       ROUND(CASE
           WHEN TotalAmount > 1000 THEN TotalAmount * 0.90
           WHEN TotalAmount > 500  THEN TotalAmount * 0.95
           ELSE TotalAmount
       END, 2) AS FinalAmount
FROM Orders;

SELECT EmployeeID, FirstName, LastName, Salary,
       CASE
           WHEN Salary >= 60000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;