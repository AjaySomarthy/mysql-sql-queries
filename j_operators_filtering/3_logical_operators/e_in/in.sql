-- IN operator usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from Drivers;

-- IN operator on Integers
select * from Drivers
where id in (201,401,601);

-- IN operator on Strings
select * from Drivers
where name in ('Anusha', 'CHitra', 'Divya');
