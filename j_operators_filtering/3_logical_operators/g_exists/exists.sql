-- EXISTS operator usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from developers_data;
select * from Drivers;

-- EXISTS usage
select dev_name 
from developers_data
where exists (
select name from Drivers);

-- EXISTS usage
select * 
from developers_data
where exists (
select name from Drivers);
