use Company_SD;

SELECT *
FROM Departments;

SELECT d.Dnum , d.Dname,(e.Fname + ' ' +e.Lname) 'Full Name'
FROM Departments d,Employee e
WHERE d.MGRSSN=e.SSN;

SELECT * FROM Project;

SELECT d.Dname,p.Pname
FROM Project p,Departments d
WHERE p.Dnum = d.Dnum;

SELECT *
FROM Employee;

SELECT *
FROM Dependent;

SELECT d.*,(e.Fname + ' ' + e.Lname) 'Full Name of employee'
FROM Dependent d
JOIN Employee e ON d.ESSN=e.SSN;

SELECT *
FROM Project;

SELECT Pnumber,Pname,Plocation
FROM Project
WHERE City in ('Cairo','Alex');

SELECT *
FROM Project
WHERE Pname LIKE 'a%';

SELECT (Fname + ' ' + Lname) 'Full Name',Dno,Salary
FROM Employee
WHERE Dno=30 AND Salary BETWEEN 1000 AND 2000;

select *
from Works_for;

SELECT (e.Fname + ' ' + e.Lname) 'employee full name',p.Pname,w.Hours
FROM Employee e
JOIN Works_for w ON e.SSN = w.Essn
JOIN Project p ON w.Pno = p.Pnumber
WHERE e.Dno = 10 AND p.Pname = 'AL Rabwah' AND w.Hours >= 10;

SELECT (e.Fname + ' ' + e.Lname) 'employee full name'
FROM Employee e
JOIN Employee s ON e.SuperSSN = s.SSN
WHERE (s.Fname +' '+ s.Lname)='Kamel Mohamed';

SELECT (e.Fname + ' ' + e.Lname) 'employee full name',p.Pname
FROM Employee e
JOIN Works_for w ON e.SSN =w.ESSn
JOIN Project p ON p.Pnumber=w.Pno
ORDER BY p.Pname;

SELECT p.Pnumber,d.Dname,e.Lname 'manager last name',e.Address,e.Bdate
FROM Project p
JOIN Departments d ON p.Dnum=d.Dnum
JOIN Employee e ON e.SSN=d.MGRSSN
WHERE p.City ='Cairo';

SELECT d.Dname,e.*
FROM Employee e
JOIN Departments d ON e.SSN=d.MGRSSN;

SELECT e.*, d.*
FROM Employee e
LEFT JOIN Dependent d ON e.SSN = d.Essn;

INSERT INTO Employee 
VALUES ('Esraa', 'EL-Tohamy', 102672, '2005-10-11', 'El Kurdy, Dakahliya, Egypt', 'F', 3000, 112233, 30);

INSERT INTO Employee (Fname, Lname, SSN, BDate, Address, Sex, DNO)
VALUES ('Sara', 'Ali', 102660, '2005-08-01', 'Alexandria, Egypt', 'F', 30);

UPDATE Employee
SET Salary = Salary * 1.2
WHERE SSN = 102672;

SELECT *
FROM Employee
WHERE SSN = 102672;