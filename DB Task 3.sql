USE Company_SD;

SELECT *
FROM Employee;
SELECT *
FROM Dependent;

SELECT d.Dependent_name,d.Sex
FROM Dependent d
JOIN Employee e ON d.ESSN=e.SSN
WHERE d.Sex='F' AND e.Sex='F'
UNION 
SELECT d.Dependent_name,d.Sex
FROM Dependent d
JOIN Employee e ON d.ESSN =e.SSN
WHERE d.Sex='M' AND e.Sex='M';

SELECT p.Pname, SUM(w.Hours) 'Total Hours'
FROM Project p
JOIN Works_for w 
ON p.Pnumber=w.Pno
GROUP BY p.Pname

SELECT d.*
FROM Departments d
JOIN Employee e ON d.Dnum = e.dno
WHERE e.ssn = (SELECT MIN(ssn) FROM employee);

SELECT d.Dname, MAX(e.Salary)'Maximum Salary', MIN(e.Salary)'Minimum Salary',AVG(e.Salary)'Average Salary'
FROM Departments d
JOIN Employee e
ON d.Dnum=e.Dno
GROUP BY d.Dname;

SELECT e.Lname 'Manager last name'
FROM Employee e
LEFT JOIN Dependent d
ON e.SSN =d.ESSN
WHERE d.Dependent_name IS NULL;

SELECT d.Dnum,d.Dname,COUNT(e.SSN) 'Number of employees'
FROM Employee e
JOIN Departments d
ON e.Dno=d.Dnum
GROUP BY d.Dnum,d.Dname
Having AVG(e.Salary)<(SELECT AVG(Salary) FROM Employee);

SELECT (e.Fname + ' ' + e.Lname) 'Employee Name',p.Pname 'Project Name',e.Dno 'Department ID'
FROM Employee e
JOIN Works_for w ON e.SSN =w.ESSn
JOIN Project p ON p.Pnumber=w.Pno
ORDER BY e.Dno, e.Lname, e.Fname;

SELECT MAX(Salary) 'Top 2 Salaries'
FROM Employee
UNION
SELECT MAX(Salary) 
FROM Employee
WHERE Salary < (SELECT MAX(Salary) FROM employee)
ORDER BY [Top 2 Salaries] DESC;

SELECT DISTINCT(e.Fname + ' ' + e.Lname) 'Employee full name'
FROM Employee e 
JOIN Dependent d
ON e.SSN =d.ESSN
WHERE d.Dependent_name LIKE e.Fname +'%'
OR d.Dependent_name LIKE e.Lname +'%'
OR d.Dependent_name LIKE '%' + e.Fname + '%'
OR d.Dependent_name LIKE '%' + e.Lname + '%'
OR d.Dependent_name LIKE '%' + e.Fname
OR d.Dependent_name LIKE '%' +e.Lname;

UPDATE Employee
SET Salary = Salary * 1.3
WHERE SSN IN (
    SELECT ESSN
    FROM Works_for w
    JOIN Project p ON w.Pno = p.Pnumber
    WHERE p.Pname = 'Al Rabwah'
);

SELECT SSN, Fname + ' ' + Lname 'Employee full name'
FROM Employee e
WHERE EXISTS (
    SELECT 1
    FROM Dependent d
    WHERE d.ESSN = e.SSN
);

SELECT *
FROM Departments;

INSERT INTO Departments
VALUES ('DEPT IT', 100, 112233, '2006-11-01');

UPDATE Departments
SET MGRSSN = 968574
WHERE Dnum = 100;

UPDATE Departments
SET MGRSSN = 102672
WHERE Dnum = 20;

UPDATE Employee
SET Superssn = 102672
WHERE SSN = 102660;

SELECT *
FROM Employee;

SELECT *
FROM Works_for;

SELECT *
FROM Departments;

SELECT *
FROM Dependent;

DELETE FROM Dependent
WHERE ESSN = 223344;

UPDATE Departments
SET MGRSSN = NULL
WHERE Dnum = 10;

UPDATE Employee
SET Superssn = NULL
WHERE Superssn = 223344;

DELETE FROM Works_for
WHERE ESSN = 223344;

DELETE FROM Employee
WHERE SSN = 223344;
