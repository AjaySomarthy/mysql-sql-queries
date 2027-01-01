-- CHECK usage

use Persons;

drop table if exists persons_data;

create table persons_data (
id int,
name varchar(255),
age int check (age >= 18),
area varchar(255));

select * from persons_data;

-- this gets executed as age >= 18 and remaining can be anything like null or not unique
insert into persons_data (id, name, age, area)
values
(5, null, 21, 'Ahmedabad'),
(6, 'Bindhu', 22, 'Ahmedabad');

-- this throws an error as age = 16
insert into persons_data (id, name, age, area)
values
(7, 'Chitra', 16, 'Bangalore');

-- this gets executed as age can be null
insert into persons_data (id, name, age, area)
values
(7, 'Chitra', null, 'Bangalore');

-- this gets executed
alter table persons_data
modify id int check (id >= 5);
