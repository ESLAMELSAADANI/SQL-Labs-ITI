--Part01
use ITI
--Q01.Retrieve number of students who have a value in their age. 
select count(*) [StudentsWithAgeValue]
from Student
where St_Age is not null

--Q02.Get all instructors Names without repetition
select distinct Ins_Name
from Instructor

--Q03.Display student with the following Format (use isNull function)
select isnull(s.St_Id,0) ID,isnull(s.St_Fname+' '+s.St_Lname,'No Name') fullName,isnull(s.Dept_Id,0) DeptId
from Student s

--Q04.	Display instructor Name and Department Name Note: display all the instructors if they are attached to a department or not
select i.Ins_Name,d.Dept_Name
from Instructor i left outer join Department d
 on d.Dept_Id = i.Dept_Id

 --Q05.	Display student full name and the name of the course he is taking  For only courses which have a grade  
 select s.St_Fname+' '+s.St_Lname  [FullName],c.Crs_Name
 from Student s inner join Stud_Course sc
  on s.St_Id = sc.St_Id
inner join Course c
 on c.Crs_Id = sc.Crs_Id
 where sc.Grade is not null

 --Q06.Display number of courses for each topic name
 select t.Top_Name,count(c.Crs_Id) [NumberOfCourses]
 from Course c,Topic t
 where t.Top_Id = c.Top_Id
 group by t.Top_Name

 --Q07.Display max and min salary for instructors
 select max(Salary) [MaxSalary],min(Salary) [MinSalary]
 from Instructor

 --Q08.Display instructors who have salaries less than the average salary of all instructors.
 select *
 from Instructor
 where Salary < (select avg(Salary) from Instructor)

 --Q09.Display the Department name that contains the instructor who receives the minimum salary.
 select d.Dept_Name
 from Department d inner join Instructor i
  on d.Dept_Id = i.Dept_Id
where i.Salary = 
(select min(Salary) from Instructor)

--Q10.Select max two salaries in instructor table. 
select top(2)*
from Instructor
order by Salary desc

--Q11.Select instructor name and his salary but if there is no salary display instructor bonus keyword. “use coalesce Function”
select Ins_Name,coalesce (cast(Salary as varchar(20)),'Instructor Bonus') [Salary]
from Instructor

--Q12.Select Average Salary for instructors 
select avg(Salary) [AvgSalary]
from Instructor

--Q13.Select Student first name and the data of his supervisor 
select student.St_Fname,super.*
from Student student,Student super
where super.St_Id = student.St_super

--Q14.Write a query to select the highest two salaries in Each Department for instructors who have salaries. “using one of Ranking Functions”
select Dept_Id,Ins_Name,Salary
from
(select *,rank() over(partition by dept_Id order by salary desc) as r
from instructor
where Salary is not null)as newT
where r<=2
--Q15. Write a query to select a random student from each department.  “using one of Ranking Functions”
select *
from
(select *,ROW_NUMBER()over(partition by dept_id order by newid())as RN
from Student)as newT
where RN=1


--Part02
use AdventureWorks2012
--Q01.Display the SalesOrderID, ShipDate of the SalesOrderHeader table (Sales schema) to show SalesOrders that occurred within the period ‘7/28/2002’ and ‘7/29/2014’
select SalesOrderID,ShipDate
from sales.SalesOrderHeader
where OrderDate between '7/28/2002' and '7/29/2014'

--Q02.Display only Products(Production schema) with a StandardCost below $110.00 (show ProductID, Name only)
select ProductID,Name
from  production.Product
where StandardCost <110

--Q03.Display ProductID, Name if its weight is unknown
select ProductID,Name
from production.Product
where Weight is null

--Q04.Display all Products with a Silver, Black, or Red Color
select *
from production.Product
where Color in('silver','black','red')

--Q05.Display any Product with a Name starting with the letter B
select *
from production.Product
where Name like 'B%'

--Q6.Run the following Query -Then write a query that displays any Product description with underscore value in its description.
UPDATE Production.ProductDescription
SET Description = 'Chromoly steel_High of defects'
WHERE ProductDescriptionID = 3

select *
from Production.ProductDescription
where Description like '%[_]%'

--Q07.Calculate sum of TotalDue for each OrderDate in Sales.SalesOrderHeader table for the period between  '7/1/2001' and '7/31/2014'
select OrderDate,sum(TotalDue) SumOfTotalDue
from Sales.SalesOrderHeader
group by OrderDate
having orderDate between '7/1/2001' and '7/31/2014'

--Q08.Display the Employees HireDate (note no repeated values are allowed)
select distinct HireDate
from HumanResources.Employee

--Q09.Calculate the average of the unique ListPrices in the Product table
select avg(ListPrice) AvgListPrice
from
(select distinct ListPrice
from Production.Product) as newT

--Q10.Display the Product Name and its ListPrice within the values of 100 and 120 the list should has the following format "The [product name] is only! [List price]" (the list will be sorted according to its ListPrice value)
select Name,CONCAT_Ws(' ','the',[Name],'is only!',[ListPrice],'$') Discription
from production.Product
where ListPrice between 100 and 120
order by ListPrice

--Q11
--a)Transfer the rowguid ,Name, SalesPersonID, Demographics from Sales.Store table  in a newly created table named [store_Archive]
--Note: Check your database to see the new table and how many rows in it?
-- b)Try the previous query but without transferring the data? 

--a) Copy With Data
select rowguid,Name,SalesPersonID,Demographics into store_Archive
from Sales.store 

--b) Copy Structure Only
select rowguid,Name,SalesPersonID,Demographics into store_Archive02
from Sales.store 
where 1 = 0

--Q12.Using union statement, retrieve the today’s date in different styles using convert or format funtion.
select format(getdate(),'dd/MM/yy') as TodayDate
union
select format(getdate(),'MM/dd/yy')
union
select format(getdate(),'MM-dd-yy')
union
select format(getdate(), 'dddd, MMMM dd, yyyy')