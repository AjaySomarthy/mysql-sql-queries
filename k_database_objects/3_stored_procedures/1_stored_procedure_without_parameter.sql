-- stored procedures usage without parameter

use School;

-- Creation od Students table is available in tables_info

-- First check the table data
select * from Students;
-- ------------------------------------------------------------------------------------------------------------
-- 1) Finding the distinction students from the students table

delimiter //
create procedure GetDistinctionStudents()
begin 
  select * from Students
  where marks >= 80;
end //
delimiter ;

-- calling the stored procedure
call GetDistinctionStudents();

-- the above should give this result
select * from Students
where marks >= 80;
-- ------------------------------------------------------------------------------------------------------------
-- 2) Finding the passed students from the students table

delimiter //
create procedure GetPassedStudents()
begin 
  select * from Students
  where marks >= 35;
end //
delimiter ;

-- calling the stored procedure
call GetPassedStudents();

-- the above should give this result
select * from Students
where marks >= 35;
-- ------------------------------------------------------------------------------------------------------------
-- 3) Finding the failed students from the table students

delimiter //
create procedure GetFailedStudents()
begin
  select * from Students
  where marks < 35;
end //
delimiter ;

-- calling the stored procedure
call GetFailedStudents();

-- the above should give this result
select * from Students
where marks < 35;
-- ------------------------------------------------------------------------------------------------------------
-- deleting the stored procedure
drop procedure GetPassedStudents;
