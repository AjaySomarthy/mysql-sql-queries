-- TIME usage

use Persons;

drop table if exists persons_data_2;

create table persons_data_2 (
id int,
name varchar(255),
dob time);

insert into persons_data_2
values
(1, 'Anusha', '01:31:40'),
(2, 'Bindhu', '02:32:40'),
(3, 'Chitra', '03:33:40');

select * from persons_data_2;

-- this gets executed
select * from persons_data_2
where dob = '02:32:40';

insert into persons_data_2
values
(4, 'Divya', '04:34:40'),
(5, 'Eesha', '05:35:40'),
(6, 'Fathima', '06:36:40');

select * from persons_data_2
where dob between '01:00:00' and '05:00:00';

select * from persons_data_2
where dob between '01:00:00' and '04:35:00';

select * from persons_data_2
where dob between '01:00:00' and '04:34:40';

select * from persons_data_2
where dob between '01:00:00' and '04:34:39';
