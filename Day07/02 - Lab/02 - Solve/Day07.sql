use iti

--Q01.Create a view that displays student full name, course name if the student has a grade more than 50. 
go
create view vstudent
as 
   select st_fname + '' + St_Lname as [full name] , Crs_Name
   from student s
   join Stud_Course sc
   on s.St_Id = sc.St_Id
   join Course c 
   on sc.Crs_Id = c.Crs_Id
   where Grade > 50
go
select * from vstudent
go

--Q02.Create an Encrypted view that displays manager names and the topics they teach.  
create view vmanger 
with encryption 
as 
   select Ins_Name , Top_Name
   from Department d
   join Instructor i
   on i.Ins_Id = d.Dept_Manager
   join Ins_Course ic
   on i.Ins_Id = ic.Ins_Id
   join Course c 
   on ic.Crs_Id = c.Crs_Id
   join Topic t
   on c.Top_Id = t.Top_Id
go
select * from vmanger
go

--Q03.Create an Encrypted view that displays manager names and the topics they teach. 
create view vdisplay
as 
   select Ins_Name , Dept_Name
   from Instructor i 
   join dbo.Department d
   on d.Dept_Id = i.Dept_Id
   where d.Dept_Name in ('java','sd')
go
select * from vdisplay
go

--Q04.  Create a view “V1” that displays student data for student who lives in Alex or Cairo. Note: Prevent the users to run the following query Update V1 set st_address=’tanta’Where st_address=’alex’;
create view v1
as
  select St_Id ,St_Fname,St_Address,St_Age
  from Student
  where St_Address in ('alex','cairo')
  with check option
go
update v1 
set st_address= 'tanta'
where st_address= 'tanta'


--Q05.5.	Create a view that will display the project name and the number of employees work on it. “Use Company DB”  
use Company_SD
go
create view vproject
as 
   select Pname , count(e.ssn) as no_employee
   from Project p 
   join works_for w
   on p.pnumber = w.pno
   join Employee e
   on e.SSN = w.ESSn
   group by Pname
go
select * from vproject
go

--Q06.Create the following schema and transfer the following tables to it 
create schema company
go
alter schema  company transfer Departments
go
create schema HumanResource
go
alter schema HumanResource transfer Employee
go

--Q07.Create index on column (manager_Hiredate) that allow u to cluster the data in table Department. What will happen?  - Use ITI DB
use ITI
create nonclustered index index1
on Department (manager_Hiredate)
go

--Q08.Create index that allow u to enter unique ages in student table. What will happen?  - Use ITI DB 
create unique index index2
on student(st_age) --there are duplicated value on st_age column
go

--Q09.Create a cursor for Employee table that increases Employee salary by 10% if Salary <3000 and increases it by 20% if Salary >=3000. Use company DB
use Company_SD;
go

declare @EmpId int, @Salary decimal(10,2);

declare Emp_Cursor cursor for
    select SSN, Salary
    from HumanResource.Employee;

open Emp_Cursor;

fetch next from Emp_Cursor into @EmpId, @Salary;

while @@FETCH_STATUS = 0
begin
    if @Salary < 3000
        update HumanResource.Employee
        set Salary = Salary * 1.1
        where SSN = @EmpId;
    else
        update HumanResource.Employee
        set Salary = Salary * 1.2
        where SSN = @EmpId;

    fetch next from Emp_Cursor into @EmpId, @Salary;
end

close Emp_Cursor;
select ssn, salary FROM HumanResource.Employee;

deallocate Emp_Cursor;


--Q10.Display Department name with its manager name using cursor. Use ITI DB
use ITI;
go

declare @DeptName varchar(50), @MgrName varchar(50);

declare Dept_Cursor cursor for
    select D.Dept_Name, I.Ins_Name
    from Department D inner join Instructor I 
	on D.Dept_Manager= I.Ins_Id;

open Dept_Cursor;

fetch next from Dept_Cursor into @DeptName, @MgrName;

while @@FETCH_STATUS = 0
begin
    print 'Department: ' + @DeptName + ' | Manager: ' + @MgrName;

    fetch next from Dept_Cursor into @DeptName, @MgrName;
end

close Dept_Cursor;
print 'Department: ' + @DeptName + ' | Manager: ' + @MgrName;
deallocate Dept_Cursor;
go

--Q11.Try to display all instructor names in one cell separated by comma. Using Cursor . Use ITI DB
declare @Name varchar(50), @AllNames varchar(MAX) = '';

declare Inst_Cursor cursor for
    select Ins_Name
    from Instructor;

open Inst_Cursor;

fetch next from Inst_Cursor into @Name;

while @@FETCH_STATUS = 0
begin
    set @AllNames = @AllNames + @Name + ', ';

    fetch next from Inst_Cursor into @Name;
end

close Inst_Cursor;

print 'All Instructors: ' + @AllNames;

deallocate Inst_Cursor

--Q12.Try to generate script from DB ITI that describes all tables and views in this DB
select 'Table' as ObjectType, t.name as ObjectName
from sys.tables t;

select 'View' as ObjectType, v.name as ObjectName
from sys.views v;