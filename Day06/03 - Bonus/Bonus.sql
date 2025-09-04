--Q01-Give an example for Hierarch id Data type
create database NewCompany

use NewCompany
create table Employees
(
  EmployeeId int Primary Key,
  Name varchar(50),
  Orgnode hierarchyid 
)

insert into Employees values
(1 ,'eslam' , hierarchyid :: GetRoot()) ,
(2 , 'ashraf' , CAST ('/1/2/' as hierarchyid)),
(3, 'abdelazem' , CAST ('/1/2/3/' as hierarchyid)),
(4 , 'mohamed' , CAST ('/1/2/3/4/' as hierarchyid));

select e. EmployeeId , e.Name , e.Orgnode.ToString()as Orgpath
from Employees e


--Q02-Create a batch that inserts 3000 rows in the employee table
create database TheCompany
use TheCompany
create table employee
(
 emp_no int Primary Key,
 emp_fname varchar(50),
 emp_lname varchar(50),
 dept_no varchar(20)
)

declare @i int = 1;

while @i <= 3000
begin
    insert into Employee (emp_no, emp_lname, emp_fname, dept_no)
    values (@i, 'Jane', 'Smith', 'd1');

    SET @i = @i + 1;
end;
select *
from employee

--Q03-Give an example for CTE (common type expression)
use Company_SD

with Top_emp as 
(
  select top(5)*
  from Employee 
  order by Salary
)
select *
from Top_emp

--Q04-Give an example for top with DML query
use TheCompany

update top(10) employee
set dept_no = 'dddddddddd1'

select * 
from employee



