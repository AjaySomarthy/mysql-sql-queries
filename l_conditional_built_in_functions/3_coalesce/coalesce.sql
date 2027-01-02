-- COALESCE usage

use School;

create table workers_data (
worker_id int,
worker_name varchar(255),
worker_salary int,
worker_expenses int);

insert into workers_data
values
(1, 'Anusha', 55000, 15000),
(2, 'Bindhu', 40000, null),
(3, 'Chitra', 30000, 10000);

select * from workers_data;

-- We will get NULL for worker_savings column for worker_id=2
select *, worker_salary - worker_expenses worker_savings
from workers_data;

-- coalesce usage
-- To avoid null values in worker_savings column we use coalesce
-- coalesce treats null values as 0
select *, worker_salary - coalesce(worker_expenses, 0) worker_savings
from workers_data;
