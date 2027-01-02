-- DATE usage

use Persons;

create table persons_data_2 (
id int,
name varchar(255),
dob date);

select * from persons_data_2;

insert into persons_data_2
values
(1, 'Anusha', '2001-01-21'),
(2, 'Bindhu', '2002-02-22'),
(3, 'Chitra', '2003-03-23');

select * from persons_data_2
where dob = '2002-02-22';

insert into persons_data_2
values
(4, 'Divya', '2004-04-24'),
(5, 'Eesha', '2005-05-25'),
(6, 'Fathima', '2006-06-26');

select * from persons_data_2
where dob between '2000-01-01' and '2003-12-31';
