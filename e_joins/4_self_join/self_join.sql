-- SELF JOIN

-- Creation of students_data, department_data tables are avialable in tables_info

use School;

-- first check the table data
select * from students_data;

select * from department_data;

-- self join
select *
from students_data s1, students_data s2
where s1.student_name = s2.student_name;

select *
from students_data s1, students_data s2
where s1.student_name <> s2.student_name;
