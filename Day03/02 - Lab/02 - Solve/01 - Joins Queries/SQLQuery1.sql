use Company_SD

--Q01.Display the Department id, name and id and the name of its manager.
select d.Dnum,d.Dname,e.Fname+e.Lname as [Manager]
from Departments d,Employee e
where e.SSN = d.MGRSSN

--Q02.Display the name of the departments and the name of the projects under its control.
select d.Dname,p.Pname
from Departments d, Project p
where d.Dnum = p.Dnum

--Q03.Display the full data about all the dependence associated with the name of the employee they depend on him/her.
select d.*,e.Fname + ' ' + e.Lname as [Employee Name]
from Employee e, Dependent d
where e.SSN = d.ESSN

--Q04.Display the Id, name and location of the projects in Cairo or Alex city.
select p.Pnumber,p.Pname,p.Plocation,p.City
from Project p
where p.City in ('Cairo','Alex')

--Q05.Display the Projects full data of the projects with a name starts with "a" letter.
select p.*
from Project p
where p.Pname like 'a%'

--Q06.display all the employees in department 30 whose salary from 1000 to 2000 LE monthly
select *
from Employee e
where e.Dno = 30 and e.Salary between 1000 and 2000

--Q07.Retrieve the names of all employees in department 10 who works more than or equal10 hours per week on "AL Rabwah" project.
select e.Fname+' '+e.Lname as [Employee]
from Employee e inner join Works_for w
 on e.SSN = w.ESSn
inner join Project p
 on p.Pnumber = w.Pno
where e.Dno = 10 and w.Hours >=10 and p.Pname = 'AL Rabwah' 

--Q08.Find the names of the employees who directly supervised with Kamel Mohamed.
select e.Fname+' '+e.Lname as [Employee]
from Employee e , Employee s
where s.SSN = e.Superssn and s.Fname = 'Kamel' and s.Lname = 'Mohamed'

--Q09.Retrieve the names of all employees and the names of the projects they are working on, sorted by the project name.
select e.Fname+' '+e.Lname as [Employee],p.Pname
from Employee e inner join Works_for w
 on e.SSN = w.ESSn
inner join Project p
 on p.Pnumber = w.Pno
order by p.Pname

--Q10.For each project located in Cairo City , find the project number, the controlling department name ,the department manager last name ,address and birthdate.
select p.Pnumber,d.Dname,e.Lname,e.Address,e.Bdate
from Employee e inner join Departments d
 on d.Dnum = e.Dno
inner join Project p
 on d.Dnum = p.Dnum 
where p.City = 'Cairo'

--Q11.Display All Data of the managers
select s.*
from Employee e , Employee s
where s.SSN = e.Superssn

--Q12.Display All Employees data and the data of their dependents even if they have no dependents
select e.*,d.*
from Employee e left outer join Dependent d
on e.SSN = d.ESSN

--Q13.Insert your personal data to the employee table as a new employee in department number 30, SSN = 102672, Superssn = 112233, salary=3000.
insert into Employee values
('Eslam','Ashraf',102672,'1-7-2002','Mansoura','M',3000,112233,30)

--Q14.Insert another employee with personal data your friend as new employee in department number 30, SSN = 102660, but don’t enter any value for salary or supervisor number to him.
insert into Employee values
('Karim','Mostafa',102660,'12-4-2002','Mansoura','M',null,null,30)

--Q15.	Upgrade your salary by 20 % of its last value.
update Employee
set Salary*=1.20
where SSN = 102672