Use Company_SD

--Q01.	Display all the employees Data.
Select *
From Employee

--Q02. Display the employee First name, last name, Salary and Department number.
Select Fname,Lname,Salary,Dno
from Employee

--Q03. Display all the projects names, locations and the department which is responsible about it.
Select Pname,Plocation,Dnum
From Project

--Q04.If you know that the company policy is to pay an annual commission for each employee with specific percent equals 10% of his/her annual salary .Display each employee full name and his annual commission in an ANNUAL COMM column (alias).
Select Fname+' '+Lname AS [Full Name], salary*12*.1 AS [annual commission]
From Employee

--Q05.Display the employees Id, name who earns more than 1000 LE monthly.
Select SSN,Fname+' '+Lname AS [Full Name],Salary
From Employee
Where Salary>1000

--Q06.Display the employees Id, name who earns more than 10000 LE annually.
Select SSN,Fname+' '+Lname AS [Full Name],Salary
From Employee
Where Salary*12>10000

--Q07.Display the names and salaries of the female employees 
Select Fname+' '+Lname AS [Full Name],Salary
From Employee
Where Sex='F'

--Q08.Display each department id, name which managed by a manager with id equals 968574.
Select Dnum,Dname
From Departments
Where MGRSSN=968574

--Q09.Dispaly the ids, names and locations of  the pojects which controled with department 10.
select Pnumber,Pname,Plocation
from Project
where Dnum = 10

