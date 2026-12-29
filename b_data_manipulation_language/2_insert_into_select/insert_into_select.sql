-- INSERT INTO SELECT usage

-- first creting a table
create table Managers2 (
id2 int,
name2 varchar(255),
department2 varchar(255));

-- first check the table data
select * from Managers;
select * from Managers2;

-- inserting all the data from managers to managers2
insert into Managers2 
select * from Managers;

-- inserting only id, name from managers to id2, name2 in managers2
insert into Managers2 (id2, name2)
select id, name from Managers;

-- inserting values using select
insert into Managers2
select 901, 'Indhu', 'IT';
