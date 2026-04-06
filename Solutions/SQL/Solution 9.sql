select * from consolidated_fact limit 5;

select max(games_year) from consolidated_fact;


select distinct event_name from consolidated_fact where games_year=(select min(games_year) from consolidated_fact) and event_name not in (select distinct event_name from consolidated_fact where games_year=(select max(games_year) from consolidated_fact));


