show databases;
use sport_analysis_db;

show tables;

select * from consolidated_fact limit 5;

with t1 as(select sport_name, count(sport_name) as in_1896 from consolidated_fact where games_year=1896 group by sport_name),
     t2 as (select sport_name, count(sport_name) as Present_time from consolidated_fact where games_year = 2016 group by sport_name)
select t2.sport_name, ifnull(t1.in_1896,0) as in_1896, t2.Present_time,ifnull(t2.Present_time-t1.in_1896,t2.Present_time) as increase from t1 right join t2 on t1.sport_name=t2.sport_name order by increase desc;

