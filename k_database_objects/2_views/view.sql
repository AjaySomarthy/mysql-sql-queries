-- VIEW usage

use Persons;

drop table if exists persons_data_1;

create table persons_data_1 (
id int,
name varchar(255),
age int,
area varchar(255));

insert into persons_data_1 (id, name, age, area)
values
(1, 'Anusha', 21, 'Ahmedabad'),
(2, 'Bindhu', 22, 'Bangalore'),
(3, 'Chitra', 23, 'Chennai'),
(1, 'Anusha', 21, 'Ahmedabad');

select * from persons_data_1;

create view persons_data_view as
select id, name
from persons_data_1
where id <= 4;

select * from persons_data_view;

create or replace view persons_data_view as
select id, name, area
from persons_data_1
where id <= 4;

create or replace view persons_data_view_1 as
select id, name, area
from persons_data_1
where id <= 4;

select * from persons_data_view_1;

drop view persons_data_view_1;
