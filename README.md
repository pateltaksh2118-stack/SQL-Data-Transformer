<div align="center">

# 🔄 Data Transformer

### Advanced SQL project for corporate data analysis

![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-F29111?style=for-the-badge)
![Queries](https://img.shields.io/badge/Queries-17-2EA44F?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-3-8957E5?style=for-the-badge)

**Joins • Subqueries • Date and String Functions • Window Functions • CASE**

[Schema](#-database-schema) • [Queries](#-query-details) • [Run it](#-getting-started) • [Viva](#-viva-questions)

</div>

---

## 🎯 Objective

To build practical skills in transforming data for reporting, analysis and complex queries, using:

- Joins
- Subqueries
- Date and string functions
- Window functions
- `CASE` expressions

## 🧩 Core Functionalities

1. Customer Information Management
2. Sales Transaction Processing
3. Employee Performance Data

## 🧱 Database Schema

```mermaid
erDiagram
    CUSTOMERS |o--o{ ORDERS : places
    CUSTOMERS {
        int CustomerID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date RegistrationDate
    }
    ORDERS {
        int OrderID PK
        int CustomerID FK
        date OrderDate
        decimal TotalAmount
    }
    EMPLOYEES {
        int EmployeeID PK
        varchar FirstName
        varchar LastName
        varchar Department
        date HireDate
        decimal Salary
    }
```

Database name: `DataTransformer`

### Customers

| Column | Type | Description |
|---|---|---|
| CustomerID | INT | Primary key |
| FirstName | VARCHAR(50) | First name |
| LastName | VARCHAR(50) | Last name |
| Email | VARCHAR(100) | Email address |
| RegistrationDate | DATE | Date of registration |

### Orders

| Column | Type | Description |
|---|---|---|
| OrderID | INT | Primary key |
| CustomerID | INT | Foreign key to Customers (NULL for a guest order) |
| OrderDate | DATE | Date of order |
| TotalAmount | DECIMAL(10,2) | Order value |

### Employees

| Column | Type | Description |
|---|---|---|
| EmployeeID | INT | Primary key |
| FirstName | VARCHAR(50) | First name |
| LastName | VARCHAR(50) | Last name |
| Department | VARCHAR(50) | Department |
| HireDate | DATE | Date of joining |
| Salary | DECIMAL(10,2) | Salary |

**Relationship:** one customer can have many orders. The Employees table is independent.

## 📊 Sample Data

**Customers**

| CustomerID | FirstName | LastName | Email | RegistrationDate |
|---|---|---|---|---|
| 1 | John | Doe | john.doe@email.com | 2022-03-15 |
| 2 | Jane | Smith | jane.smith@email.com | 2021-11-02 |

**Orders**

| OrderID | CustomerID | OrderDate | TotalAmount |
|---|---|---|---|
| 101 | 1 | 2023-07-01 | 150.50 |
| 102 | 2 | 2023-07-03 | 200.75 |

**Employees**

| EmployeeID | FirstName | LastName | Department | HireDate | Salary |
|---|---|---|---|---|---|
| 1 | Mark | Johnson | Sales | 2020-01-15 | 50000.00 |
| 2 | Susan | Lee | HR | 2021-03-20 | 55000.00 |

The script also adds a few extra rows so that joins, subqueries and discounts show meaningful results.

## 📝 Queries Performed

| No. | Task | Concept |
|---|---|---|
| 1 | Orders with customer details | `INNER JOIN` |
| 2 | All customers and their orders | `LEFT JOIN` |
| 3 | All orders and their customers | `RIGHT JOIN` |
| 4 | All customers and all orders | Full outer join using `UNION` |
| 5 | Customers with orders above the average amount | Subquery |
| 6 | Employees earning above the average salary | Subquery |
| 7 | Year and month of each order | `YEAR()`, `MONTH()` |
| 8 | Days since each order | `DATEDIFF()`, `CURDATE()` |
| 9 | Date as DD-MMM-YYYY | `DATE_FORMAT()` |
| 10 | Full name of customers | `CONCAT()` |
| 11 | Replace "John" with "Jonathan" | `REPLACE()` |
| 12 | Uppercase first name, lowercase last name | `UPPER()`, `LOWER()` |
| 13 | Remove extra spaces from email | `TRIM()` |
| 14 | Running total of order amounts | `SUM() OVER()` |
| 15 | Rank orders by amount | `RANK()` |
| 16 | Discount based on order amount | `CASE` |
| 17 | Salary category of employees | `CASE` |

## 🔍 Query Details

> Click a query to see its code.

<details>
<summary><b>1. INNER JOIN</b></summary>
<br>

Returns only orders that match a customer. The guest order (105) is left out.

```sql
SELECT o.OrderID, o.OrderDate, o.TotalAmount,
       c.CustomerID, c.FirstName, c.LastName, c.Email
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;
```

</details>

<details>
<summary><b>2. LEFT JOIN</b></summary>
<br>

Keeps every customer. A customer with no order shows NULL in the order columns.

```sql
SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;
```

</details>

<details>
<summary><b>3. RIGHT JOIN</b></summary>
<br>

Keeps every order. The guest order shows NULL in the customer columns.

```sql
SELECT o.OrderID, o.OrderDate, o.TotalAmount,
       c.CustomerID, c.FirstName, c.LastName
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;
```

</details>

<details>
<summary><b>4. FULL OUTER JOIN</b></summary>
<br>

Combines both outer joins. `UNION` removes the duplicate matched rows.

```sql
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;
```

</details>

<details>
<summary><b>5. Customers with orders above the average amount</b></summary>
<br>

The inner query finds the average order amount; the outer query lists customers who beat it.

```sql
SELECT CustomerID, FirstName, LastName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);
```

</details>

<details>
<summary><b>6. Employees with salary above average</b></summary>
<br>

Compares each salary with the average salary of all employees.

```sql
SELECT EmployeeID, FirstName, LastName, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);
```

</details>

<details>
<summary><b>7. Year and month of OrderDate</b></summary>
<br>

Splits a date into separate year and month columns.

```sql
SELECT OrderID, OrderDate,
       YEAR(OrderDate)  AS OrderYear,
       MONTH(OrderDate) AS OrderMonth
FROM Orders;
```

</details>

<details>
<summary><b>8. Days since order</b></summary>
<br>

`DATEDIFF` subtracts the order date from today, so the result changes daily.

```sql
SELECT OrderID, OrderDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder
FROM Orders;
```

</details>

<details>
<summary><b>9. Format OrderDate</b></summary>
<br>

`%d` is the day, `%b` the short month name and `%Y` the four-digit year.

```sql
SELECT OrderID,
       DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;
```

</details>

<details>
<summary><b>10. Full name</b></summary>
<br>

Joins the first and last name with a space between them.

```sql
SELECT CustomerID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;
```

</details>

<details>
<summary><b>11. Replace part of a string</b></summary>
<br>

Changes only the output. The stored data stays the same.

```sql
SELECT CustomerID, FirstName,
       REPLACE(FirstName, 'John', 'Jonathan') AS NewFirstName
FROM Customers;
```

</details>

<details>
<summary><b>12. Uppercase and lowercase</b></summary>
<br>

Changes the letter case in the output.

```sql
SELECT CustomerID,
       UPPER(FirstName) AS FirstNameUpper,
       LOWER(LastName)  AS LastNameLower
FROM Customers;
```

</details>

<details>
<summary><b>13. Trim email</b></summary>
<br>

Removes spaces at the start and end of the email, not in the middle.

```sql
SELECT CustomerID,
       TRIM(Email) AS CleanEmail
FROM Customers;
```

</details>

<details>
<summary><b>14. Running total</b></summary>
<br>

A window function adds each order to the total of the earlier ones.

```sql
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal
FROM Orders;
```

</details>

<details>
<summary><b>15. Rank orders</b></summary>
<br>

The highest amount gets rank 1. Equal amounts share a rank and the next rank is skipped.

```sql
SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS AmountRank
FROM Orders;
```

</details>

<details>
<summary><b>16. Discount</b></summary>
<br>

Checks the larger limit first, then shows the discount and final amount.

```sql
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
```

</details>

<details>
<summary><b>17. Salary category</b></summary>
<br>

Puts each employee into High, Medium or Low.

```sql
SELECT EmployeeID, FirstName, LastName, Salary,
       CASE
           WHEN Salary >= 60000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;
```

</details>

## 📏 Business Rules

**Discount**

| TotalAmount | Discount |
|---|---|
| Above 1000 | 10% |
| Above 500, up to 1000 | 5% |
| 500 or below | No discount |

**Salary category**

| Salary | Category |
|---|---|
| 60000 and above | High |
| 50000 to 59999.99 | Medium |
| Below 50000 | Low |

## 🚀 Getting Started

### Requirements

- MySQL 8.0 or newer (needed for window functions)
- MySQL Workbench or the MySQL command line

### Run the project

1. Clone or download this repository.
2. Open a terminal in the project folder.
3. Run:

```bash
mysql -u root -p < data_transformer.sql
```

In MySQL Workbench, open `data_transformer.sql` and click **Execute**.

> **Warning:** the script drops any existing database named `DataTransformer` before creating it again.

## 💡 Concepts Explained

| Concept | Meaning |
|---|---|
| Primary key | Uniquely identifies each row |
| Foreign key | Links a row to a row in another table |
| Join | Combines rows from two tables |
| Subquery | A query inside another query |
| Window function | Calculates across rows without merging them |
| `CASE` | Applies if-else logic in a query |

## 🔧 Troubleshooting

| Problem | Solution |
|---|---|
| Error near `OVER` | Upgrade to MySQL 8.0 or newer |
| Access denied | Check your MySQL username and password |
| No database selected | Run `USE DataTransformer;` |
| Duplicate entry | Run the whole script again from the top |

## 🎓 Viva Questions

**1. What is the difference between INNER JOIN and LEFT JOIN?**
INNER JOIN returns only matching rows. LEFT JOIN returns all rows of the left table.

**2. Why is UNION used in query 4?**
MySQL does not support FULL OUTER JOIN.

**3. What is the difference between UNION and UNION ALL?**
UNION removes duplicate rows; UNION ALL keeps them.

**4. What is the difference between RANK and DENSE_RANK?**
RANK skips numbers after a tie; DENSE_RANK does not.

**5. What is the difference between WHERE and HAVING?**
WHERE filters rows before grouping; HAVING filters groups.

## 🔮 Future Improvements

- Add a Products table and order items
- Create views for common reports
- Add stored procedures for discounts
- Add indexes on frequently joined columns

## 📁 Project Structure

```
.
├── data_transformer.sql   # Tables, sample data and all 17 queries
└── README.md              # Project documentation
```

---

<div align="center">

⭐ **If this project helped you, give it a star!** ⭐

</div>
