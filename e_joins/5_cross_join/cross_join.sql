-- CROSS JOIN

-- Creation of students_data, department_data tables are avialable in tables_info

use School;

-- first check the table data
select * from students_data;

select * from department_data;

-- cross join
select *
from students_data
cross join department_data;

-- if we add where class then this cross join become inner join
select *
from students_data s 
cross join department_data d 
where s.student_id=d.dept_id;
