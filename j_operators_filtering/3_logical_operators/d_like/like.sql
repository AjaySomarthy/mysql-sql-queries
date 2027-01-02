-- LIKE operator usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from Drivers;

-- LIKE operator on Strings
select * from Drivers
where name like '%';

select * from Drivers
where name like '%a';

select * from Drivers
where name like '%A';

select * from Drivers
where name like 'a%';

select * from Drivers
where name like '%a%';

select * from Drivers
where name like '_i%';
