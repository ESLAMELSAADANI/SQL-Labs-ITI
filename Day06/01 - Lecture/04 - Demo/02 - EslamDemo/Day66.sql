use ITI

declare @x int
select @x= St_Age from Student  where St_Id = 5
select @x [Age]

declare @y nvarchar(50)
update student 
set St_Age = 45,@y =St_Fname 
where St_Id = 5
select @y Age

select @@SERVERNAME
update student set St_Fname = 'Khaliiiiiid' where St_Fname = 'Khaliiiid'
select @@ROWCOUNT
select @@VERSION
update student set St_Ag+=1
go
select @@ERROR --207
insert into Student values (15,'eslam','ahmed','cairo',20,10,6)
select @@IDENTITY

declare @t table (ages int)
insert into @t
select St_Age from Student where St_Address = 'alex'
select * from @t

declare @s varchar(20) = '*',@tab varchar(20) = 'student'
execute( 'select '+@s+' from '+ @tab)

select * from sys.all_columns

if exists(select name from sys.tables where name = 'student')
 select 'Table student is exists' Message
else
 create table student 
 (
	stud_Id int,
	stud_FName varchar(20)
 )