-- ANY operator usage

use Company;

-- Creation of Drivers table is avialable in tables_info

-- first check the table data
select * from Drivers;
select * from developers_data;

-- any usage
select *
from Drivers
where name = any (
select dev_name from developers_data);

-- this will also give same result as above
select * from Drivers
where name in ('Anusha', 'Bindhu', 'Chitra');
------------------------------------------------------------------------------------------
create database Products;

use Products;

create table books_data (
book_id int,
book_name varchar(255),
book_cost int,
book_area varchar(255));

insert into books_data 
values
(1, 'C', 100, 'Hyderabad'),
(2, 'Java', 200, 'Bangalore'),
(3, 'Python', 300, 'Mumbai'),
(4, 'R', 400, 'Chennai'),
(5, 'Scala', 500, 'Delhi');

create table clothes_data (
clothes_id int,
clothes_name varchar(255),
clothes_area varchar(255));

insert into clothes_data 
values
(6, 'Shirt', 'Mumbai'),
(7, 'Pant', 'Kolkata'),
(8, 'Baniyan', 'Hyderabad'),
(9, 'Hoodie', 'Pune');

-- first check the table data
select * from books_data;

select * from clothes_data;

-- any usage
select * from books_data 
where book_area = any (
select clothes_area from clothes_data);

-- since clothes_data is having Hyderabad, Mumbai areas in clothes_are, the below will give same result
select * from books_data
where book_area in ('Hyderabad', 'Mumbai');
