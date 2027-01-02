-- Transaction with rollback

use Company;

-- first check the salary for id = 101 before transaction and it is 60000
select * from Drivers;

start transaction;

update Drivers
set salary = 90000
where id = 101;

-- checking the updated data before rollback
-- now check the salary for id = 101 and it is 90000
select * from Drivers;

rollback;

-- checking the data after rollback
-- now check the salary for id = 101 and it is 60000
select * from Drivers;
