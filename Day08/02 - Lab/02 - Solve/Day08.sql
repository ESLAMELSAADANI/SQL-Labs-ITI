use ITI
--Q01.Create a stored procedure without parameters to show the number of students per department name.[use ITI DB] 
go
create or alter procedure get_students_per_department
as
begin
    select d.dept_name, count(s.st_id) as num_of_students
    from department d left join student s
	on d.dept_id = s.dept_id
    group by d.dept_name
end
go

exec get_students_per_department

--Q02.Create a stored procedure that will check for the # of employees in the project p1 if they are more than 3 print message to the user “'The number of employees in the project p1 is 3 or more'” if they are less display a message to the user “'The following employees work for the project p1'” in addition to the first name and last name of each one. [Company DB] 
use company_sd
go

create or alter procedure check_employees_in_p1
as
begin
    declare @emp_count int;

    select @emp_count = count(*)
    from Works_for w inner join HumanResource.Employee e
	on w.ESSn = e.SSN
    where w.Pno = 100

    if @emp_count >= 3
        print 'the number of employees in the project p1 is 3 or more';
    else
    begin
        print 'the following employees work for the project p1';
        select e.fname, e.lname
        from Works_for w inner join HumanResource.employee e
		on w.ESSn = e.SSN
        where w.Pno = 100
    end
end
go

exec check_employees_in_p1

--Q03.Create a stored procedure that will be used in case there is an old employee has left the project and a new one become instead of him. The procedure should take 3 parameters (old Emp. number, new Emp. number and the project number) and it will be used to update works_on table. [Company DB]
go
create or alter procedure replace_employee_in_project
    @old_empno int,
    @new_empno int,
    @projectno int
as
begin
    update Works_for
    set ESSn = @new_empno
    where ESSn = @old_empno and Pno = @projectno;
end
go

exec replace_employee_in_project 108596, 1078956, 100

--Q04.add column budget in project table and insert any draft values in it then then Create an Audit table with the following structure 

go

alter table project add budget decimal(12,2);

update project set budget = 100000;

create table projectbudget_audit
(
    projectno int,
    username nvarchar(100),
    modifieddate datetime,
    budget_old decimal(12,2),
    budget_new decimal(12,2)
)
go

create or alter trigger tr_projectbudget_audit
on project
after update
as
begin
    if update(budget)
    begin
        insert into projectbudget_audit(projectno, username, modifieddate, budget_old, budget_new)
        select
            i.Pnumber,
            suser_sname(),
            getdate(),
            d.budget,
            i.budget
        from inserted i inner join deleted d
		on i.Pnumber = d.Pnumber;
    end
end
go

update project set budget = budget + 5000 where Pnumber = 100

select * from projectbudget_audit

--Q05.Create a trigger to prevent anyone from inserting a new record in the Department table [ITI DB]Print a message for user to tell him that he can’t insert a new record in that table”
use iti
go

create or alter trigger tr_preventinsert_department
on department
instead of insert
as
begin
    print 'you can’t insert a new record in department table!';
end
go

insert into department(dept_id, dept_name) values (100, 'test dept');

--Q06.Create a trigger that prevents the insertion Process for Employee table in March [Company DB].
use company_sd
go

create or alter trigger tr_preventinsert_employee_march
on HumanResource.Employee
instead of insert
as
begin
    if month(getdate()) = 3
        print 'you can’t insert a new employee record in march!';
    else
        insert into HumanResource.Employee(SSN, fname, lname, Dno, salary,Bdate)
        select SSN, fname, lname, Dno, salary,Bdate
		from inserted
end
go

insert into HumanResource.Employee(SSN, fname, lname, Dno, salary,Bdate)
values (999, 'test', 'user', 20, 4000, getdate());

--Q07.Create a trigger on student table after insert to add Row in Student Audit table (Server User Name , Date, Note) where note will be “[username] Insert New Row with Key=[Key Value] in table [table name]”
use iti
go

create table student_audit
(
    serverusername varchar(100),
    actiondate datetime,
    note varchar(500)
)
go
create or alter trigger tr_student_audit_insert
on student
after insert
as
begin
    insert into student_audit(serverusername, actiondate, note)
    select
        suser_sname(),getdate(),suser_sname() + ' insert new row with key=' + cast(i.st_id as nvarchar) + ' in table student'
    from inserted i
end
go

insert into student(st_id, st_fname, st_lname, dept_id) values (600, 'ahmed', 'ali', 10);
select * from student_audit;

--Q08.Create a trigger on student table instead of delete to add Row in Student Audit table (Server User Name, Date, Note) where note will be“ try to delete Row with Key=[Key Value]”
use iti
go

create or alter trigger tr_student_audit_delete
on student
instead of delete
as
begin
    insert into student_audit(serverusername, actiondate, note)
    select
        suser_sname(),getdate(), 'try to delete row with key=' + cast(d.st_id as nvarchar)
    from deleted d;
end
go

delete from student where st_id = 500;

select * from student_audit
