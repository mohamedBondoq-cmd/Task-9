CREATE DATABASE TaskNine

Go
Use TaskNine
go

create table Employees
(
 id int identity primary key ,
 F_Name varchar(100) ,
 L_Name varchar(100) ,
 Salary decimal (18 , 0) 
)

go

CREATE PROCEDURE GetAllEmployees
AS 
begin
select *
from Employees
end;

go

EXEC GetAllEmployees

go

CREATE PROCEDURE GetHighSalaryEmployees (@MinSalary AS decimal (18 , 0))
AS
begin
select 
F_Name+ ' ' +L_Name as FullName,
Salary
from Employees
where
Salary > @MinSalary
order by
Salary
end;

go

 EXEC GetHighSalaryEmployees 200

go


CREATE PROCEDURE AddEmployee
@F_Name varchar(100),
@L_Name varchar(100),
@Salary decimal
AS
begin
insert into Employees (F_Name , L_Name , Salary)
values (@F_Name , @L_Name , @Salary)
end;

go

EXEC AddEmployee 
 'Mohamed' , 'Ahmed' , 5000;
 EXEC AddEmployee
 'Menna' , 'Ashraf' , 7000;
 EXEC AddEmployee
 'Omar' , 'Nour' , 7000;
 EXEC AddEmployee
 'Amr' , 'Hassan' , 2000;
  EXEC AddEmployee
  'Hamid' , 'Mohamed' , 3000;

 go

 CREATE TABLE EmployeeLog
 (
  id int primary key identity ,
  Employeeid int ,
  Action varchar(50),
  ActionDate datetime2 ,
  constraint fk_EmployeeLog_Employees
  foreign key (Employeeid)
  references Employees(id) 
 );

 go

 CREATE TRIGGER TR_Employee_AfterInsert
 ON Employees
 AFTER INSERT
 As BEGIN
 insert into EmployeeLog(Employeeid , Action , ActionDate)
 select id , 
 'inserted' , 
 GETDATE()
 from inserted;
 end;

 go