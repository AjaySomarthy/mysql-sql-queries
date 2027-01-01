-- RANK usage

use College;

select * from Students;

-- rank() for entire table
select *,
rank() over(order by marks desc) as Rank1
from Students;

-- rank() department wise
select *,
rank() over(partition by branch order by marks desc) as Rank1
from Students;
