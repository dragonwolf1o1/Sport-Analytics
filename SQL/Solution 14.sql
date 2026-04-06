select region_name, event_name, sum(case when medal_name = 'Gold' then 1 else 0 end) as gold, sum(case when medal_name = 'Silver' then 1 else 0 end) as silver, sum(case when medal_name = 'Bronze' then 1 else 0 end) as bronze,sum(case when medal_name = 'NA' then 1 else 0 end) as Without_medal
from consolidated_fact where medal_name is not null group by region_name, event_name order by region_name, gold desc;


