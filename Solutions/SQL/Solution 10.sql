with cte1 as(
select person_weight,
lead(person_weight) over(order by person_weight)-person_weight as weight_diff,
row_number() over(order by person_weight) as rn
from (select distinct person_weight from consolidated_fact) t),

cte2 as(
select person_height,
lead(person_height) over(order by person_height)-person_height as height_diff,
row_number() over(order by person_height) as rn
from (select distinct person_height from consolidated_fact) t)

select cte1.person_weight,cte1.weight_diff,cte2.person_height,cte2.height_diff
from cte1 join cte2 on cte1.rn=cte2.rn;