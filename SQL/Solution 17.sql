# Geographical Factor
select region_name, sport_name, sum(case when medal_name in ('Gold','Silver','Bronze') then 1 end) as total_medal_count
from consolidated_fact
where games_season = 'Winter'
group by region_name, sport_name
having total_medal_count > 6;

Cultural Factor

select region_name, sport_name, sum(case when medal_name in ('Gold','Silver','Bronze') then 1 end) as total_medal_count
from consolidated_fact
where sport_name in ('Table Tennis', 'Badminton')
group by region_name, sport_name
having total_medal_count > 6;

