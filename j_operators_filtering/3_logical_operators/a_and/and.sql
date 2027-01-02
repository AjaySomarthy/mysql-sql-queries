-- AND usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from Drivers;

select * from Drivers
where shift = 'Day' and salary >= 60000;

-- AND , OR in one query
-- This and following, both give different outputs
select * from Drivers
where shift = 'Day' and (salary = 55000 or salary = 45000);

select * from Drivers
where shift = 'Day' and salary = 55000 or salary = 45000;
