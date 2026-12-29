-- UPDATE usage

-- first check the table and its data
select * from managers;

-- updating a single value of one column
update managers
set name = "Anusha Patel"
where id = 101;

-- updating multiple values of a single column
update managers
set department = 'HR'
where id >= 501;

-- updating all the values of one column
update managers
set department = 'Finance';

-- updating all the values of multiple columns
update managers
set name = 'Anusha', department = 'IT';
