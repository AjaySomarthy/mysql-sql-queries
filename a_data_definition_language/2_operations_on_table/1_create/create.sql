-- CREATE TABLE usage

-- creating a table
create table Employees (
id int,
name varchar(255),
salary int);

-- it will show only column names because table has no data yet
select * from Employees;

-- adding rows into the table
insert into Employees (id, name, salary)
values
(101, "Anusha", 90500),
(201, "Bindhu", 85600),
(301, "Chitra", 45000),
(401, "Divya", 20500);

-- now it show the data of table
select * from Employees;
------------------------------------------------------------------------------------------------------------------
-- creating another table from existing table
create table HighPayEmployees as
select * from Employees
where salary >= 50000;

select * from HighPayEmployees;

-- creating another table from existing table with required columns
create table LowPayEmployees as
select name, salary
from Employees
where salary < 50000;

select * from LowPayEmployees;
