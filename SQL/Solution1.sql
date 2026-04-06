use sport_analysis_db;
select games_year, season from games where season='Summer' order by games_year;

select season,games_year,lead(games_year) over(order by games_year)-games_year as date_difference from games;

show tables;

select * from noc_region;
