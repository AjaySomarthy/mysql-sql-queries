-- stored procedures usage with parameter

use School;

-- Creation od Students table is available in tables_info

-- First check the table data
select * from students;
-- ------------------------------------------------------------------------------------------------------------
-- 1) Finding the distinction students & Passed students from the students table

delimiter //
create procedure GetDistinctionOrFailedStudents(
    in marks1 int
)
begin
  select * from students
  where marks >= marks1;
end //
delimiter //  

-- calling the stored procedure
call GetDistinctionOrFailedStudents(80);
call GetDistinctionOrFailedStudents(35);
-- ------------------------------------------------------------------------------------------------------------
-- 2) Finding the failed students from the students table

delimiter //
create procedure GetFailedStudentsWithParameter(
    in marks1 int
    )
begin 
  select * from students 
  where marks < marks1;
end //
delimiter ;

-- calling the procedure
call GetFailedStudentsWithParameter(35);
