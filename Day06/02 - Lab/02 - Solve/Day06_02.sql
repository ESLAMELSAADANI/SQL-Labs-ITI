use iti
go
--Q01-Create a scalar function that takes date and returns Month name of that date.
create or alter function MonthOfTheDate(@date date)
returns varchar(20)
as
 begin
	declare @month varchar(20)
   select @month = format(@date,'MMMM')
   return @month
 end
 go
 select dbo.MonthOfTheDate(GETDATE()) MonthName
 go

 --Q02.Create a multi-statements table-valued function that takes 2 integers and returns the values between them.
 create or alter function ValuesBetween2Int(@num01 int,@num02 int)
 returns @t table
			(
				nums int
			)
as 
begin
  declare @num int = @num01+1
  while @num < @num02
  begin
	insert into @t 
	select @num
	set @num +=1
  end
  return;
end
go
select * from ValuesBetween2Int(1,10)
go

--Q03.Create inline function that takes Student No and returns Department Name with Student full name.
create or alter function Dept_Student_No(@studentNo int)
returns table
as
return
(
	select d.Dept_Name,s.St_Fname+' '+s.St_Lname FullName
	from Student s inner join Department d
	on d.Dept_Id = s.Dept_Id
	where s.St_Id = @studentNo
)
go
select * from Dept_Student_No(1)
go

--Q04.Create a scalar function that takes Student ID and returns a message to user 
create or alter function MessageBasedOnId(@StudId int)
returns varchar(50)
as
 begin
	declare @result01 varchar(50)
	declare @result02 varchar(50)
	declare @message varchar(50)
	
	select @result01 =
	s.St_Fname
	from Student s
	where s.St_Id = @StudId

	select @result02 =
	s.St_Lname
	from Student s
	where s.St_Id = @StudId

	if @result01 is null and @result02 is null
		set @message = 'First name & last name are null'
	else if @result01 is null 
		set @message =  'First name is null'
	else if @result02 is null 
		set @message = 'Last name is null'
	else 
		set @message =  'First name & last name are not null' 
	
	return @message
 end
 go
 select dbo.MessageBasedOnId(3) Message
 go

 --Q05.Create inline function that takes integer which represents manager ID and displays department name, Manager Name and hiring date 
 create or alter function ManagerData(@MGRID int)
 returns table
 as
 return
 (
	select d.Dept_Name,i.Ins_Name,d.Manager_hiredate
	from Department d inner join Instructor i
	on i.Ins_Id = d.Dept_Manager
	where d.Dept_Manager = @MGRID
 )

 go
 select * from ManagerData(4)
 go

 --Q06.Create multi-statements table-valued function that takes a string
 create or alter function NameBasedOnString(@string varchar(50))
 returns @t table(name varchar(50))
 as
 begin
	if @string = 'first name'
		insert into @t select isnull(St_Fname,'No FName') from Student
	else if @string = 'last name'
		insert into @t select isnull(St_Lname,'No LName') from Student
	else if @string = 'full name'
		insert into @t select isnull(St_Fname+' '+St_Lname,'No Name') from Student
	else
		insert into @t select 'Invalid Input'
	return;
 end

 go
 select * from NameBasedOnString('last name')
 go

 --Q07.Write a query that returns the Student No and Student first name without the last char
 select St_Id,SUBSTRING(St_Fname,1,len(st_fname)-1)
 from Student

 --Q08.Wirte query to delete all grades for the students Located in SD Department 

 delete sc
 from Student s inner join Department d
 on d.Dept_Id = s.Dept_Id
 inner join Stud_Course sc
 on s.St_Id = sc.St_Id
 where d.Dept_Name = 'SD'

 --Q09.Using Merge statement between the following two tables [User ID, Transaction Amount]
 create table DailyTransaction(UserId int,Amount int)
 create table LastTransaction(UserId int,Amount int)

 insert into DailyTransaction values
 (1,1000),
 (2,2000),
 (3,1000)

  insert into LastTransaction values
 (1,4000),
 (4,2000),
 (2,10000)


 merge into dailyTransaction as T
 using lastTransaction as S
 on t.UserId = S.UserId
	when matched and S.amount>T.amount then
	update
		set t.amount = s.amount
	when not matched by target then
	insert
		values(s.UserId,amount)
	when not matched by source then
	delete;