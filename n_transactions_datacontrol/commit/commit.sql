-- Transaction with Commit

use Company;

-- first check the salary for id = 101 before transaction and it is 60000
select * from Drivers;

start transaction;

update Drivers
set salary = 90000
where id = 101;

-- now check the salary for id = 101 and it is 90000
select * from Drivers;

-- commit permanently saves the changes made during the transaction
commit;
-- ==============================================================================
-- we can not rollback a transaction after committing it

rollback;

-- the salary will be 90000 only not changed to 60000
select * from Drivers;
