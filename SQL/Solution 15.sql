
#Thos countries who won the minimum medal but this medal are gold.
with cte1 as(
select region_name,count(medal_name) as tg from consolidated_fact where medal_name in ('Gold','Silver','Bronze') group by region_name)
select c.* from consolidated_fact as c join cte1 as ct on c.region_name=ct.region_name where medal_name='Gold' and ct.tg<=5;

#Find using age outliers
select * from consolidated_fact where medal_name is not null and medal_name <> 'NA' and (games_competitor_age<14 or games_competitor_age>50) order by games_competitor_age desc;