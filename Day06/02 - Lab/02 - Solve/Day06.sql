use ITI
--Q01. Create a scalar function that takes date and returns Month name of that date.
go
create function dbo.getmonthname (@dt date)
returns nvarchar(20)
as
begin
    return datename(month, @dt)
end
go
select dbo.getmonthname('2025-08-16') as monthname;
go

--Q02. Create a multi-statements table-valued function that takes 2 integers and returns the values between them.
create function dbo.getnumbersbetween (@start int, @end int)
returns @numbers table (value int)
as
begin
    declare @i int = @start + 1
    while @i < @end
    begin
        insert into @numbers values (@i)
        set @i += 1
    end
    return
end
go
select * from dbo.getnumbersbetween(2, 10);
go

--Q03.Create inline function that takes Student No and returns Department Name with Student full name.
create function dbo.getstudentdept (@studid int)
returns table
as
return
(
    select s.st_fname + ' ' + isnull(s.st_lname,'') as fullname,d.dept_name
    from student s inner join department d
	on s.dept_id = d.dept_id
    where s.st_id = @studid
)
go
select * from dbo.getstudentdept(1);
go

--Q04.Create a scalar function that takes Student ID and returns a message to user 
create function dbo.checkstudentnames (@studid int)
returns nvarchar(100)
as
begin
    declare @fname varchar(50), @lname varchar(50), @msg varchar(50)

    select @fname = st_fname, @lname = st_lname
    from student
    where st_id = @studid

    if @fname is null and @lname is null
        set @msg = 'first name & last name are null'
    else if @fname is null
        set @msg = 'first name is null'
    else if @lname is null
        set @msg = 'last name is null'
    else
        set @msg = 'first name & last name are not null'

    return @msg
end
go
select dbo.checkstudentnames(5) as namestatus;
go

--Q05.Create inline function that takes integer which represents manager ID and displays department name, Manager Name and hiring date 
create function DisplayMGR(@ID int)
returns table 
as 
return
(
select D.Dept_Name , I.Ins_Name Manager_Name, D.Manager_hiredate 
from Department D inner join Instructor I
on I.Ins_Id = D.Dept_Manager
where I.Ins_Id = @ID
)

--Q06.Create multi-statements table-valued function that takes a string
create function dbo.getstudentnames (@type varchar(50))
returns @names table (result varchar(50))
as
begin
    if @type = 'first name'
        insert into @names
        select isnull(st_fname,'')
        from student

    else if @type = 'last name'
        insert into @names
        select isnull(st_lname,'')
        from student

    else if @type = 'full name'
        insert into @names
        select isnull(st_fname,'') + ' ' + isnull(st_lname,'')
        from student

    return
end
go
select * from dbo.getstudentnames('first name');
select * from dbo.getstudentnames('last name');
select * from dbo.getstudentnames('full name');
go

--Q07.Write a query that returns the Student No and Student first name without the last char
select st_id, left(st_fname, len(st_fname) - 1) as fname_withoutlastchar
from student;
go

--Q08.Wirte query to delete all grades for the students Located in SD Department 
delete g
from stud_course g inner join student s 
on g.st_id = s.st_id
inner join department d
on s.dept_id = d.dept_id
where d.dept_name = 'sd';
go

--Q09.Using Merge statement between the following two tables [User ID, Transaction Amount]
create table dailytransactions (
    userid int primary key,
    amount decimal(10,2)
);

create table lasttransactions (
    userid int primary key,
    amount decimal(10,2)
);

insert into dailytransactions values (1, 1000), (2, 2000), (3, 1000);
insert into lasttransactions values (1, 4000), (4, 2000), (2, 10000);

merge into dailytransactions as d
using lasttransactions as l
on d.userid = l.userid
when matched then
    update set d.amount = l.amount
when not matched by target then
    insert (userid, amount) values (l.userid, l.amount)
when not matched by source then
    delete;
