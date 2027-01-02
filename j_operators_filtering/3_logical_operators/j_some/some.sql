-- SOME operator usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from Drivers;
select * from developers_data;

-- some usage
select *
from Drivers
where name = some (
select dev_name from developers_data);

-- this will also give same result as above
select * from Drivers
where name in ('Anusha', 'Bindhu', 'Chitra');
--------------------------------------------------------------------------------------
use Products;

-- first check the table data
select * from books_data;

select * from clothes_data;

-- some usage
select * from books_data 
where book_area = some (
select clothes_area from clothes_data);

-- since clothes_data is having Hyderabad, Mumbai areas in clothes_are, the below will give same result
select * from books_data
where book_area in ('Hyderabad', 'Mumbai');
