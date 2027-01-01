-- DENSE RANK usage

use College;

select * from Students;

-- dense_rank() for entire table
select *,
dense_rank() over(order by marks desc) as DenseRank
from Students;

-- dense_rank() department wise
select *,
dense_rank() over(partition by branch order by marks desc) as DenseRank
from Students;
