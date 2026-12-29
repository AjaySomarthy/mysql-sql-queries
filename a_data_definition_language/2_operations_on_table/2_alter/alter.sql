-- ALTER TABLE usage

-- altering a table, adding a column
alter table Company.Employees
add department varchar(255);

-- to check the data in table every time for different actions
select * from Company.Employees;

-- altering a table, deleting a column
alter table Company.Employees
drop column salary;

-- altering a table, renaming a column
alter table Company.Employees
rename column name to fullname;

-- altering a table, renaming the table name
alter table Company.Employees
rename to Company.NewEmployees;

-- this throws an error as Employees is not exist now
select * from Company.Employees;

select * from Company.NewEmployees;

-- altering a table, modifying column datatype
alter table Company.NewEmployees
modify id varchar(255);

-- altering a table, modifying column datatype with adding a not null constraint
alter table Company.NewEmployees
modify fullname varchar(200) not null;

-- altering a table, with adding a unique constraint
alter table Company.NewEmployees
modify fullname varchar(200) unique;

-- altering a table, with adding a primary key constraint
alter table Company.NewEmployees
modify fullname varchar(200) primary key;

-- altering a table, with adding a check constraint
alter table Company.NewEmployees
add constraint chk_id check (id >= 100);
