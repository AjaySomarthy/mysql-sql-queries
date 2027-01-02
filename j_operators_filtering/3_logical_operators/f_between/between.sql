-- BETWEEN operator usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from Drivers;

-- BETWEEN operator on Integers
select * from Drivers
where id between 201 and 401;

-- BETWEEN operator on Strings
select * from Drivers
where name between 'Bindhu' and 'Divya';
