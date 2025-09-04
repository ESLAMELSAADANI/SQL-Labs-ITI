use Test_ITI

create table Instructor
(
	Id int primary key identity(1,1),
	Salary int default(3000),
	OverTime int unique,
	BD date,
	FName varchar(50),
	LName varchar(50),
	NetSalay as (Salary+OverTime) persisted,
	Age as year(getdate()) - year(BD),
	HireDate date default(getdate()),
	Address varchar(50) check(Address in ('cairo','alex'))	
)

create table Course
(
	CId int primary key identity(1,1),
	CName varchar(50),
	Duration int unique,
	InstId int,
	 foreign key (InstId) references Instructor(Id)
        on delete cascade
        on update cascade
)

create table Lab
(
	LId int,
	CId int,
	Location varchar(50),
	Capacity int check(Capacity<20),
	primary key(LId,CId),
	foreign key (CId) references Course(CId)
        on delete cascade
        on update cascade

)

create table InstCourses
(
	InstId int,
	CId int,
	primary key(InstId,CId),
	 foreign key (InstId) references Instructor(Id)
        on delete cascade
        on update cascade,
	foreign key(CId) references Course(CId)
)

