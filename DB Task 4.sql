--Use ITI DB
USE ITI;

--1. Retrieve number of students who have a value in their age
SELECT *
FROM Student;

SELECT COUNT(*) 'Students count'
FROM Student
WHERE St_Age IS NOT NULL;

--2. Get all instructors Names without repetition
SELECT DISTINCT (Ins_Name)
FROM Instructor;

--3. Display student with the following format (use isNull function)
SELECT s.St_Id 'Student ID',
ISNULL(s.st_Fname,'') + ' ' + ISNULL(s.St_Lname,'') 'Student Full Name',
ISNULL(d.Dept_Name,'No Department') 'Department name'
FROM Student s
LEFT JOIN Department d
ON s.Dept_Id =d.Dept_Id;

--4. Display instructor Name and Department Name
SELECT i.Ins_Name 'Instructor Name',d.Dept_Name 'Department Name'
FROM Instructor i
JOIN Department d
ON i.Dept_Id=d.Dept_Id;

--5. display student full name and the name of the course he is taking for only courses which have a grade
SELECT *
FROM Course;
SELECT *
FROM Stud_Course;

SELECT (s.St_Fname + ' ' + s.St_Lname) 'Student Full Name', c.Crs_Name 'Course Name'
FROM Student s
JOIN Stud_Course sc ON s.St_Id=sc.St_Id
JOIN Course c ON c.Crs_Id=sc.Crs_Id
WHERE sc.Grade IS NOT NULL;

--6. display number of courses for each topic name
SELECT *
FROM Topic;

SELECT t.Top_Name 'Topic Name', COUNT(c.Crs_Name) 'Number of Courses'
FROM Topic t
JOIN Course c ON t.Top_Id=c.Top_Id
GROUP BY t.Top_Name;

--7. Display Max and Min Salary for instructors
SELECT Max(Salary) 'Max Salary',MIN(Salary) 'Min Salary'
FROM Instructor;

--8. Display instructors who have salaries less than the average salary of all instructors
SELECT *
FROM Instructor
WHERE Salary <(SELECT AVG(Salary)
                FROM Instructor);

--9. display the department name that contains the instructor who receives the minimum salary
SELECT d.Dept_Name
FROM Instructor i
JOIN Department d 
ON i.Dept_Id =d.Dept_Id
WHERE i.Salary=(SELECT MIN(Salary)
                FROM Instructor);

--10. Select Max two salaries in instructor table
SELECT DISTINCT Top 2 Salary 'Top 2 Salaries'
FROM Instructor
ORDER BY [Top 2 Salaries] DESC;


--11. SELECT Instructor name and his salary but if there is no salary display instructor bonus 'use one of coalesce functions'
SELECT Ins_Name, COALESCE(Salary, Bonus) 'Salary Or Bonus'
FROM Instructor;

--12. SELECT average salary for instructors
SELECT AVG(Salary) 'Average Salary'
FROM Instructor;

--13. SELECT student first name and the data of his supervisor
SELECT s.St_Fname 'Student first name', i.*
FROM Student s
JOIN Instructor i 
ON s.St_super = i.Ins_Id;

--14. Write a query to select the highest two salaries in each department for instructors who have salaries 'using one of ranking functions'
SELECT Ins_Name, Salary, Dept_Id
FROM (
    SELECT Ins_Name, Salary, Dept_Id,
           DENSE_RANK() OVER(PARTITION BY Dept_Id ORDER BY Salary DESC) 'Ranked Salary'
    FROM Instructor
    WHERE Salary IS NOT NULL
)[Ranked Data]
WHERE [Ranked Salary] <= 2;

--15. Write a query to select a random student from each department 'using one of ranking functions'
SELECT St_Id, St_Fname + ' ' + St_Lname 'Full name', Dept_Id
FROM (
    SELECT *, ROW_NUMBER() OVER(PARTITION BY Dept_Id ORDER BY NEWID()) 'New Rank'
    FROM Student
)[New Data]
WHERE [New Rank] = 1;

--------------------------------------------------------------------------------------------------------------
--Use AdventureWorks DB
USE AdventureWorks2012;

--1. Display the SalesOrderID, ShipDate of the SalesOrderHeader table (Sales schema) to designate Sales Orders That occurred within the period '7/28/2002' and '7/29/2014'
SELECT *
FROM Sales.SalesOrderHeader;

SELECT SalesOrderID, ShipDate
FROM Sales.SalesOrderHeader
WHERE ShipDate BETWEEN '2002-07-28' AND '2014-07-29';

--2. Display only Products(Production schema) with a StandardCost below $110.00 (Show ProductID, Name only)
SELECT *
FROM Production.Product;

SELECT ProductID, Name
FROM Production.Product
WHERE StandardCost < 110.00;

--3. Diplay ProductID, Name if its weight is unknown
SELECT ProductID, Name
FROM Production.Product
WHERE Weight IS NULL;

--4. Display all products with a silver, black or red color
SELECT ProductID, Name
FROM Production.Product
WHERE Color IN ('Silver','Black','Red');

--5. Display any product with a name starting with the letter B
SELECT ProductID, Name
FROM Production.Product
WHERE Name LIKE 'B%';

--6. Run the following Query
Update Production.ProductDescription
SET Description='Chromoly steel_High of defects'
WHERE ProductDescriptionID = 3;

--Then write a query that displays any product description with underscore value in its description
SELECT ProductDescriptionID,Description
FROM Production.ProductDescription
WHERE Description LIKE '%\_%' ESCAPE '\';

--7. Calculate sum of TotalDue for each OrderDate in Sales.SalesOrderHeader table for the period between '7/1/2001' and '7/31/2014'
SELECT OrderDate, SUM(TotalDue) 'Sum of total due day'
FROM Sales.SalesOrderHeader
WHERE OrderDate BETWEEN '2001-07-01' AND '2014-07-31'
GROUP BY OrderDate;

--8. Display the Employees HireDate (note no repeated values are allowed)
SELECT *
FROM HumanResources.Employee;

SELECT DISTINCT HireDate
FROM HumanResources.Employee;

--9. Calculate the average of the unique ListPrices in the product table
SELECT AVG(DISTINCT ListPrice) 'Average of unique prices'
FROM Production.Product;

--10. Display the product Name and its ListPrice within the value of 100 and 120 the list should has the following format 'The [product name] is only! [ListPrice]' (The list will be sorted according to its ListPrice value)
SELECT ('The ' + Name + ' is only! ' + CAST (ListPrice AS VARCHAR)) 'The product info'
FROM Production.Product
WHERE ListPrice BETWEEN 100 AND 120
ORDER BY ListPrice;

--11. 
--a) Transfer the rowguid, Name, SalesPersonID, Demographics from Sales.Store table in a newly created table named [store_Archive]
SELECT rowguid, Name, SalesPersonID, Demographics
INTO Store_Archive
FROM Sales.Store;

--Check new table
SELECT *
FROM Store_Archive;

--b) Try the previous query but without transferring the data?
SELECT rowguid, Name, SalesPersonID, Demographics
INTO Store_Archive_empty
FROM Sales.Store
WHERE 1=0;

--check new table
SELECT *
FROM Store_Archive_empty;

--12. Using union statement, retrieve the today's date in different styles
SELECT CONVERT(VARCHAR, GETDATE(), 101) 'today Date With US format' 
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 103) 'today Date With UK format'
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 105) 'today Date With EU format';

--Part-3: Bonus
--Display results of the following two statements and explain what is meaning of @@AnyExpression

SELECT @@VERSION 'Version info'
--retrieve the full information about SQL Server version and its build and its operating system

SELECT @@SERVERNAME 'Server Name'
--retrieve the name of server that SQL Server related to

/* Any variable that starts with @@ in SQL Server is called a System Function / Global Variable.
These are built-in system variables that return information about the server or the current session.*/
