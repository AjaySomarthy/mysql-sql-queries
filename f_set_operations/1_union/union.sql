-- UNION usage

-- Creation of developers_data, testers_data tables are avialable in tables_info

use Company;

-- first check the table data
select * from developers_data;
select * from testers_data;

-- union
select * from developers_data
union
select * from testers_data;
