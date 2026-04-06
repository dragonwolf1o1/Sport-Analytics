with cte1 as(
select distinct event_name, row_number() over (partition by event_name order by games_year) as row_val, games_year from consolidated_fact)
select event_name,games_year from cte1 where row_val=1 and games_year=(select max(games_year) from cte1) order by games_year desc;

