-- = operator usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from Drivers;

-- = operator on Strings
select * from Drivers
where name = 'Anusha';

-- = operator on Integers
select * from Drivers
where salary = 45000;


-- returns 1
select 10=10;

-- returns 0
select 10=9;
