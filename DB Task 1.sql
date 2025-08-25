use Company_SD;

SELECT * 
FROM Employee;

SELECT Fname,Lname,Salary,Dno
FROM Employee;

SELECT *
FROM Project;

SELECT *
FROM Departments;

SELECT p.Pname,p.Plocation,d.Dname
FROM Project p, Departments d
WHERE p.Dnum=d.Dnum;

SELECT (Fname + ' '+Lname) AS 'Full Name',Salary,(0.1*Salary*12) AS 'ANNUAL COMM'
FROM Employee;

SELECT SSN,(Fname + ' '+Lname) AS 'Full Name'
FROM Employee
WHERE Salary>1000;

SELECT SSN,(Fname + ' '+Lname) AS 'Full Name'
FROM Employee
WHERE (12*Salary)>1000;

SELECT (Fname + ' '+Lname) AS 'Full Name',Salary
FROM Employee
WHERE Sex='F';

SELECT Dnum,Dname
FROM Departments 
WHERE MGRSSN=968574;

SELECT Pnumber,Pname,Plocation
FROM Project
WHERE Dnum=10;