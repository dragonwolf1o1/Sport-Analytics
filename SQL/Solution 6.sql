use sport_analysis_db;

show tables;

with cte as(
select sport_name,region_name,count from(
select distinct sport_name,region_name,count(*) as count, row_number() over (partition by sport_name order by count(*) desc) as row_val from consolidated_fact group by sport_name,region_name) as t1
where row_val=1)
select * from cte order by count desc;



with cte as(
select sport_name,region_name,count from(
select distinct sport_name,region_name,count(*) as count, row_number() over (partition by sport_name order by count(*) desc) as row_val from consolidated_fact group by region_name,sport_name) as t1
where row_val=1)
select * from cte order by count desc;




select sport_name,region_name,count from(
select distinct sport_name,region_name,count(*) as count, row_number() over (partition by sport_name order by count(*) desc) as row_val from consolidated_fact group by sport_name,region_name) as t1
where sport_name='Badminton';