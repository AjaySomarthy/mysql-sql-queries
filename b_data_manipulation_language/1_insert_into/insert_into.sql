-- INSERT INTO usage

use Company;

-- first creating a table
create table Managers (
id int, name varchar(255), department varchar(255));

-- inserting into all the columns
insert into Managers (id, name, department)
values
(101, 'Anusha', 'Sales'),
(201, 'Bindhu', 'Marketing'),
(301, 'Chitra', 'Finance'),
(401, 'Divya', 'IT');

select * from Managers;

-- inserting into all the columns without mentioning column names
insert into Managers
values
(501, 'Eesha', 'Banking'),
(601, 'Fathima', 'Non-IT');

-- insert into to required columns
insert into Managers (id,name)
values
(701, 'Geetha'),
(801, 'Haima');
