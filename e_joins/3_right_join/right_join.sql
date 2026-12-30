-- RIGHT JOIN

-- Creation of students_data, department_data tables are avialable in tables_info

use School;

-- first check the table data
select * from students_data;

select * from department_data;

-- right join
select *
from students_data s 
right join department_data d 
on s.student_id=d.dept_id;

select s.student_id, s.student_name, d.dept_name
from students_data s 
right join department_data d 
on s.student_id=d.dept_id;

select *
from department_data d 
right join students_data s 
on d.dept_id=s.student_id;
