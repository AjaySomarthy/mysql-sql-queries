-- INDEX usage

use Persons;

create table persons_data_1 (
id int,
name varchar(255),
age int,
area varchar(255));

select * from persons_data_1;

insert into persons_data_1 (id, name, age, area)
values
(1, 'Anusha', 21, 'Ahmedabad'),
(2, 'Bindhu', 22, 'Bangalore'),
(3, 'Chitra', 23, 'Chennai'),
(1, 'Anusha', 21, 'Ahmedabad');

-- creating an index 
create index indx_data_1
on persons_data_1 (id,name,age);

-- inspecting index properties
show index from persons_data_1;

-- retrieving detailed index information 
SELECT TABLE_NAME, INDEX_NAME, COLUMN_NAME, SEQ_IN_INDEX 
FROM INFORMATION_SCHEMA.STATISTICS 
WHERE TABLE_SCHEMA = 'Persons';

-- dropping an index
alter table persons_data_1
drop index indx_data_1;
