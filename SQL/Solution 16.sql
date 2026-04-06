with participation_stats as (select region_name, games_year, count(distinct person_id) as athlete_count
from consolidated_fact group by region_name, games_year), growth_calc as (select region_name, avg(case when games_year < 1960 then athlete_count end) as early_avg, avg(case when games_year > 2000 then athlete_count end) as recent_avg
from participation_stats group by region_name) select region_name, early_avg, recent_avg, (recent_avg - early_avg) as absolute_growth
from growth_calc where early_avg is not null and recent_avg is not null order by absolute_growth desc;