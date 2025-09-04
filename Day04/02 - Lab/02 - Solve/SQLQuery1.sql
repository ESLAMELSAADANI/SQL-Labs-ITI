use Company_SD

--Q01.Display (Using Union Function)
--		a.	 The name and the gender of the dependence that's gender is Female and depending on Female Employee.
--		b.	 And the male dependence that depends on Male Employee.

select d.Dependent_name,d.Sex
from Dependent d inner join Employee e
on e.SSN = d.ESSN
where e.Sex = 'F' and d.Sex = 'F'

union

select d.Dependent_name,d.Sex
from Dependent d inner join Employee e
on e.SSN = d.ESSN
where e.Sex = 'M' and d.Sex = 'M'

--Q02.For each project, list the project name and the total hours per week (for all employees) spent on that project.
select p.Pname,sum(w.Hours) as TotalHours
from Project p, Works_for w
where p.Pnumber = w.Pno
group by p.Pname

--Q03.Display the data of the department which has the smallest employee ID over all employees' ID.
select *
from Departments 
where Dnum = (
	select e.Dno 
	from Employee e
	where SSN = (select min(ssn) from Employee)
)

--Q04.For each department, retrieve the department name and the maximum, minimum and average salary of its employees.
select d.Dname , max(e.Salary) as [max Salary], min(e.Salary) as [min Salary], avg(e.Salary) as [avg Salary]
from Departments d inner join Employee e
 on d.Dnum = e.Dno
group by d.Dname

--Q05.List the full name of all managers who have no dependents.
select Fname +' '+Lname as [Full Name]
from Employee
where SSN not in (select ESSN from Dependent )

--Q06.For each department-- if its average salary is less than the average salary of all employees-- display its number, name and number of its employees.
select d.Dname,d.Dnum,count(e.SSN) [EmployeeNumber], avg(e.Salary) as [AverageSalary]
from Departments d inner join Employee e
on d.Dnum = e.Dno
group by d.Dname,d.Dnum
having avg(e.Salary) < (select avg(Salary) from Employee)

--Q07.Retrieve a list of employee’s names and the projects names they are working on ordered by department number and within each department, ordered alphabetically by last name, first name.
select e.Fname+' '+e.Lname as [Name],p.Pname,d.Dnum,d.Dname
from Employee e inner join Works_for w
 on e.SSN = w.ESSn
inner join Project p
 on p.Pnumber = w.Pno
inner join Departments d
 on d.Dnum = p.Dnum
order by d.Dnum,e.Lname,e.Fname

--Q08.Try to get the max 2 salaries using sub query
select distinct Salary
from Employee e1
where 2 > (
    select count(distinct Salary)
    from Employee e2
    where e2.Salary > e1.Salary
)
order by Salary desc;

--Q09.Get the full name of employees that is similar to any dependent name
select e.Fname+' '+e.Lname as [Name]
from Employee e
where e.Fname+' '+e.Lname in (select Dependent_name from Dependent)

--Q10.Display the employee number and name if at least one of them have dependents (use exists keyword) self-study.
select e.SSN,e.Fname + ' ' + e.Lname as [Name]
from Employee e
where exists (
    select 1
    from Dependent d
    where d.ESSN = e.SSN
);

--Q11.In the department table insert new department called "DEPT IT”, with id 100, employee with SSN = 112233 as a manager for this department. The start date for this manager is '1-11-2006'
insert into Departments values
('DEPT IT',100,112233,'1-11-2006')

--Q12.	Do what is required if you know that : Mrs.Noha Mohamed(SSN=968574)  moved to be the manager of the new department (id = 100), and they give you(your SSN =102672) her position (Dept. 20 manager) 
--			a.	First try to update her record in the department table
--			b.	Update your record to be department 20 manager.
--			c.	Update the data of employee number=102660 to be in your teamwork (he will be supervised by you) (your SSN =102672)

update Departments
set MGRSSN = 968574
where Dnum = 100

update Departments
set MGRSSN = 102672
where Dnum = 20

update Employee
set Superssn = 102672
where SSN = 102660

--13.Unfortunately the company ended the contract with Mr. Kamel Mohamed (SSN=223344) so try to delete his data from your database in case you know that you will be temporarily in his position.
--		Hint: (Check if Mr. Kamel has dependents, works as a department manager, supervises any employees or works in any projects and handle these cases).

update Employee
set Superssn = 102672
where Superssn = 223344

update Works_for
set ESSn = 102672
where ESSn = 223344

update Departments
set MGRSSN = 102672
where MGRSSN = 223344

delete from Employee
where SSN = 223344

--14.Try to update all salaries of employees who work in Project ‘Al Rabwah’ by 30%
update Employee
 set Salary*=1.3
from Employee e inner join Works_for w
 on e.SSN = w.ESSn
inner join Project p
 on p.Pnumber = w.Pno
where p.Pname = 'Al Rabwah'
