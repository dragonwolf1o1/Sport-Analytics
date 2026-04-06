use sport_analysis_db;

show tables;
select season, games_name,games_year,coalesce(games_year - lag(games_year) over (order by games_year),0) as year_gap from games order by games_year;
