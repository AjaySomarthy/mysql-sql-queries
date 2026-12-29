-- ALTER TABLE usage

-- altering a table, adding a column
alter table Employees
add department varchar(255);

-- to check the data in table every time for different actions
select * from Employees;

-- altering a table, deleting a column
alter table Employees
drop column salary;

-- altering a table, renaming a column
alter table Employees
rename column name to fullname;

-- altering a table, renaming the table name
alter table Employees
rename to NewEmployees;

-- this throws an error as Employees is not exist now
select * from Employees;

select * from NewEmployees;

-- altering a table, modifying column datatype
alter table NewEmployees
modify id varchar(255);

-- altering a table, modifying column datatype with adding a not null constraint
alter table NewEmployees
modify fullname varchar(200) not null;

-- altering a table, with adding a unique constraint
alter table NewEmployees
modify fullname varchar(200) unique;

-- altering a table, with adding a primary key constraint
alter table NewEmployees
modify fullname varchar(200) primary key;

-- altering a table, with adding a check constraint
alter table NewEmployees
add constraint chk_id check (id >= 100);
