# LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/consolidated_fact.csv'
# INTO TABLE consolidated_fact
# FIELDS TERMINATED BY ','
# ENCLOSED BY '"'
# LINES TERMINATED BY '\r\n'
# IGNORE 1 ROWS;

# SHOW VARIABLES LIKE "secure_file_priv";
#
# show tables;

select * from consolidated_fact limit 10;
select games_year,sport_name,count(*) as used from consolidated_fact group by sport_name,games_year order by games_year desc;

select games_year,sport_name,count(*) from consolidated_fact group by sport_name,games_year order by games_year desc;

select sport_name,min(games_year) as yet from consolidated_fact group by sport_name order by yet desc;