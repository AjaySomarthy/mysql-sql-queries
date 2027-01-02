-- wildcards usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from Drivers;


-- % wildcard usage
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


-- _ wildcard usage
select * from Drivers
where name like '_n_sh_';

select * from Drivers
where name like 'B_ndh_';


-- %_ wildcards both
select * from Drivers
where name like '_i%';
