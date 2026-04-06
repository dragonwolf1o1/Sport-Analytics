with yearly_medals as (select region_name, games_year, count(medal_name) as medal_count
                       from consolidated_fact where medal_name in ('Gold', 'Silver', 'Bronze') group by region_name, games_year
                                                                                                                                                                )
select region_name, count(distinct games_year) as total_year_played, avg(medal_count) as average_medals, max(medal_count) as maximum_medals
from yearly_medals group by region_name order by total_year_played desc, average_medals desc;