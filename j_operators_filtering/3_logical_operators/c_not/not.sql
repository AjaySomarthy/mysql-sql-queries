-- NOT usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from Drivers;

-- Not EQUAL
select * from Drivers
where not shift = 'Day';

select * from Drivers
where id != 101;

select * from Drivers
where salary <> 55000;


-- NOT >
select * from Drivers
where not salary > 55000;

-- NOT >=
select * from Drivers
where not salary >= 55000;

-- NOT <
select * from Drivers
where not salary < 55000;

-- NOT <=
select * from Drivers
where not salary <= 55000;

-- NOT LIKE
select * from Drivers
where not name like 'A%';

-- NOT IN 
select * from Drivers
where not id in (101, 201);

-- NOT BETWEEN
select * from Drivers
where not id between 101 and 301;
