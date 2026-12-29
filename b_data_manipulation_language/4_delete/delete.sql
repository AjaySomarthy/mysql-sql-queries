-- DELETE usage

-- first check the table and its data
select * from managers;

-- deleting a single row from the table
delete from managers
where id = 401;

-- deleting multiple rows from the table
delete from managers
where id >= 600;

-- deleting all the rows from the table
delete from managers;
