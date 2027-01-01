-- DEFAULT usage

use Persons;

drop table if exists persons_data;

create table persons_data (
id int,
name varchar(255),
age int default 18,
area varchar(255));

select * from persons_data;

-- this gets executed
insert into persons_data (id, name, age, area)
values
(1, 'Anusha', 21, 'Ahmedabad'),
(2, 'Bindhu', 13, 'Bangalore');

-- this gets executed as age is default with 18
insert into persons_data (id, name, area)
values
(1, 'Anusha', 'Ahmedabad');

-- modifying the area column with default value 'Chennai'
alter table persons_data
modify area varchar(255) default 'Chennai';

insert into persons_data (name, age)
values
('Anusha', 21);

-- dropping the default constraint on area
alter table persons_data
alter area drop default;

-- now, this won't get executd
-- once we drop any default constraint, we have to pass null manually
insert into persons_data (name, age)
values
('Anusha', 21);

-- this gets executed
insert into persons_data (name, age, area)
values
('Anusha', 21, null);
