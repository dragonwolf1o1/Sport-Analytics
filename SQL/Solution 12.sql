# On the basis of Medals

with gold as(select region_name, count(medal_name) as total from consolidated_fact where medal_name='Gold' group by region_name),
     silver as(select region_name, count(medal_name) as total from consolidated_fact where medal_name='Silver' group by region_name),
     bronze as(select region_name, count(medal_name) as total from consolidated_fact where medal_name='Bronze' group by region_name),
     non as (select region_name, count(medal_name) as total from consolidated_fact where medal_name='NA' group by region_name)
select g.region_name, g.total as Total_Gold, s.total as Total_Silver, b.total as Total_Bronze, n.total as Without_Medal from gold as g join silver as s on g.region_name=s.region_name join bronze as b on s.region_name=b.region_name join non as n on b.region_name=n.region_name;

# On the basis of weight and height and age


select region_name, medal_name, avg(person_height) as average_height, avg(person_weight) as average_Weight, avg(games_competitor_age) as average_Age from consolidated_fact
group by region_name, medal_name order by region_name, medal_name desc;


#Which medal they actually gain on the basis of gender.
select region_name, person_gender, sum(case when medal_name = 'Gold' then 1 else 0 end) as gold, sum(case when medal_name = 'Silver' then 1 else 0 end) as silver, sum(case when medal_name = 'Bronze' then 1 else 0 end) as bronze, sum(case when medal_name is null or medal_name = 'NA' then 1 else 0 end) as na
from consolidated_fact group by region_name, person_gender order by region_name, person_gender;


#On the basis of event name
select region_name, event_name, sum(case when medal_name = 'Gold' then 1 else 0 end) as gold, sum(case when medal_name = 'Silver' then 1 else 0 end) as silver, sum(case when medal_name = 'Bronze' then 1 else 0 end) as bronze,sum(case when medal_name = 'NA' then 1 else 0 end) as Without_medal
from consolidated_fact where medal_name is not null group by region_name, event_name order by region_name, gold desc;


