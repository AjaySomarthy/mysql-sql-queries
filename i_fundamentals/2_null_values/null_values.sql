-- NULL usage

use College;

create table Teachers (
name varchar(255),
salary int);

insert into Teachers (name, salary)
values
('Anusha', 55000),
('Bindhu', null),
(null, 35000),
(null, null);

select * from Teachers;

-- is null to check the nulls
select * from Teachers
where name is null;

select * from Teachers
where salary is null;

-- is not null to check not nulls
select * from Teachers
where name is not null;

select * from Teachers
where salary is not null;
