-- <> operator usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from Drivers;

-- <> operator
select * from Drivers
where salary <> 45000;
