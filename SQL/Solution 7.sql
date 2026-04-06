
select sport_name, person_gender,count(sport_name) from consolidated_fact group by sport_name,person_gender;


select distinct sport_name,count(*) from consolidated_fact where person_gender='M' group by sport_name order by sport_name;

with male as (
select distinct sport_name,count(*) as male_count from consolidated_fact where person_gender='M' group by sport_name),female as (select distinct sport_name,count(*) as female_count from consolidated_fact where person_gender='F' group by sport_name)
select f.sport_name,ifnull(m.male_count,0) as male_count,ifnull(f.female_count,0) as female_count,abs(ifnull(m.male_count,0)-ifnull(f.female_count,0)) as comparision from male as m right join female as f on m.sport_name=f.sport_name order by comparision desc;



