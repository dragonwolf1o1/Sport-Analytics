# Sports Analytics: Olympic Games Analysis

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL 8.0" />
  <img src="https://img.shields.io/badge/Power_BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=000000" alt="Power BI Dashboard" />
  <img src="https://img.shields.io/badge/Data-1896_to_2016-1F6FEB?style=for-the-badge" alt="Olympic Data Range" />
  <img src="https://img.shields.io/badge/Fact_Rows-268%2C150-0A7E8C?style=for-the-badge" alt="268,150 Fact Rows" />
</p>

## Project Overview

This project is an end-to-end sports analytics case study built around historical Olympic Games data. It combines raw CSV files, a normalized MySQL schema, exploratory and analytical SQL queries, and a Power BI dashboard to study athlete participation, event evolution, medal outcomes, country performance, and demographic trends across Olympic history.

The repository is structured to show the full analytics workflow:

- raw and prepared datasets in CSV/Excel format
- relational modeling in MySQL
- analytical querying with CTEs and window functions
- dashboard delivery in Power BI

The data spans **51 Olympic editions** across **Summer and Winter Games**, from **1896 to 2016**.

## Project Highlights

| Metric | Value |
| --- | ---: |
| Olympic editions | 51 |
| Athletes | 128,854 |
| Sports | 66 |
| Events | 757 |
| Athlete-game participation records | 180,252 |
| Event participation / outcome records | 260,971 |
| Analytics-ready fact rows | 268,150 |

## Project Objectives

The main goal of this project is to turn Olympic participation data into a reusable analytics model that can answer practical business-style questions such as:

- How has Olympic participation changed over time?
- Which countries dominate specific sports?
- How do medal outcomes differ by country, gender, and event?
- Which sports grew, disappeared, or remained stable across Olympic history?
- How do athlete age, height, and weight relate to participation and medal patterns?
- Which countries show long-term consistency versus short-term peaks?

## Tech Stack

| Layer | Tools / Assets |
| --- | --- |
| Data storage | CSV, Excel |
| Database | MySQL 8+ |
| Querying | SQL, CTEs, window functions |
| Visualization | Power BI |
| Output artifacts | `.sql`, `.csv`, `.xlsx`, `.pbix` |

## Dataset Snapshot

### Core files

| File | Description | Rows |
| --- | --- | ---: |
| `CSV/city.csv` | Olympic host cities | 42 |
| `CSV/games.csv` | Olympic editions by year and season | 51 |
| `CSV/games_city.csv` | mapping between games and host cities | 52 |
| `CSV/sport.csv` | sports master table | 66 |
| `CSV/event.csv` | Olympic events by sport | 757 |
| `CSV/medal.csv` | medal categories | 4 |
| `CSV/noc_region.csv` | NOC to country/region mapping | 231 |
| `CSV/person.csv` | athlete master data | 128,854 |
| `CSV/person_region.csv` | athlete to region mapping | 130,521 |
| `CSV/games_competitor.csv` | athlete participation by Olympic edition | 180,252 |
| `CSV/competitor_event.csv` | event participation and medal outcome | 260,971 |
| `CSV/consolidated_fact.csv` | denormalized analytics-ready fact table | 268,150 |

### Consolidated fact columns

The analytics layer in `CSV/consolidated_fact.csv` contains the following fields:

`game_id`, `games_competitor_id`, `games_competitor_age`, `event_name`, `sport_name`, `games_year`, `game_name`, `games_season`, `games_decade`, `game_city`, `medal_name`, `person_full_name`, `person_gender`, `person_height`, `person_weight`, `person_id`, `region_id`, `noc`, `region_name`

## Analytics Workflow

```mermaid
flowchart LR
    A[Raw CSV files] --> B[MySQL relational schema]
    B --> C[Joins and analytical SQL]
    C --> D[Consolidated fact table]
    D --> E[Power BI dashboard]
    C --> F[Standalone SQL solutions]
```

## Data Model

The project uses a normalized model for storage and a denormalized fact table for analysis and dashboarding.

```mermaid
erDiagram
    GAMES {
        int id PK
        int games_year
        string games_name
        string season
    }

    CITY {
        int id PK
        string city_name
    }

    GAMES_CITY {
        int games_id FK
        int city_id FK
    }

    SPORT {
        int id PK
        string sport_name
    }

    EVENT {
        int id PK
        int sport_id FK
        string event_name
    }

    PERSON {
        int id PK
        string full_name
        string gender
        int height
        int weight
    }

    NOC_REGION {
        int id PK
        string noc
        string region_name
    }

    PERSON_REGION {
        int person_id FK
        int region_id FK
    }

    GAMES_COMPETITOR {
        int id PK
        int games_id FK
        int person_id FK
        int age
    }

    MEDAL {
        int id PK
        string medal_name
    }

    COMPETITOR_EVENT {
        int event_id FK
        int competitor_id FK
        int medal_id FK
    }

    GAMES ||--o{ GAMES_CITY : hosted_in
    CITY ||--o{ GAMES_CITY : maps_to
    SPORT ||--o{ EVENT : contains
    PERSON ||--o{ PERSON_REGION : linked_to
    NOC_REGION ||--o{ PERSON_REGION : linked_to
    GAMES ||--o{ GAMES_COMPETITOR : includes
    PERSON ||--o{ GAMES_COMPETITOR : participates_as
    EVENT ||--o{ COMPETITOR_EVENT : appears_in
    GAMES_COMPETITOR ||--o{ COMPETITOR_EVENT : competes_in
    MEDAL ||--o{ COMPETITOR_EVENT : awards
```

## Key Analysis Themes

The SQL scripts in `SQL/` explore several meaningful Olympic analytics questions:

| Theme | Example question(s) | Related scripts |
| --- | --- | --- |
| Olympic timeline | What is the gap between editions? How do Summer and Winter sequences compare? | `Solution1.sql`, `Solution 2.sql` |
| Sport growth | Which sports expanded most from 1896 to 2016? | `Solution 5.sql` |
| Regional dominance | Which country leads each sport by participation or presence? | `Solution 6.sql`, `Solution 11.sql` |
| Gender mix | How does male vs female participation vary by sport? | `Solution 7.sql` |
| Event evolution | Which events were introduced late, or existed in early years but not recent ones? | `Solution 8.sql`, `Solution 9.sql` |
| Physical profile analysis | How do height and weight distributions vary? | `Solution 10.sql` |
| Medal pattern analysis | How do medals vary by region, event, gender, age, height, and weight? | `Solution 12.sql`, `Solution 14.sql` |
| Country consistency | Which countries have the most stable medal history over time? | `Solution 13.sql` |
| Outliers | Which medalists are unusually young or old? Which low-medal countries still earned gold? | `Solution 15.sql` |
| Participation growth | Which countries increased athlete participation the most between early and recent eras? | `Solution 16.sql` |
| Geographic and cultural effects | Which countries perform strongly in Winter sports or culturally concentrated sports? | `Solution 17.sql` |

## Repository Structure

```text
Sports Analytics/
|-- CSV/
|   |-- city.csv
|   |-- competitor_event.csv
|   |-- event.csv
|   |-- games.csv
|   |-- games_city.csv
|   |-- games_competitor.csv
|   |-- medal.csv
|   |-- noc_region.csv
|   |-- person.csv
|   |-- person_region.csv
|   |-- sport.csv
|   |-- consolidated_fact.csv
|   |-- Combined_Sheets.xlsx
|   `-- CSV.zip
|
|-- SQL/
|   |-- olympics_city.sql
|   |-- olympics_games.sql
|   |-- olympics_games_city.sql
|   |-- olympics_sport.sql
|   |-- olympics_event.sql
|   |-- olympics_person.sql
|   |-- olympics_noc_region.sql
|   |-- olympics_person_region.sql
|   |-- olympics_games_competitor.sql
|   |-- olympics_medal.sql
|   |-- olympics_competitor_event.sql
|   `-- Solution*.sql
|
`-- Solutions/
    |-- PowerBI/
    |   `-- Power_BI.pbix
    `-- SQL/
        `-- selected SQL solution files
```

## How to Run the Project

### Option 1: Rebuild the normalized MySQL database

1. Create a new MySQL database.
2. Choose a single schema name and use it consistently.
3. Run the SQL dump files in dependency order:

```sql
-- Suggested order
olympics_city.sql
olympics_games.sql
olympics_games_city.sql
olympics_sport.sql
olympics_event.sql
olympics_medal.sql
olympics_noc_region.sql
olympics_person.sql
olympics_person_region.sql
olympics_games_competitor.sql
olympics_competitor_event.sql
```

4. Execute the analysis scripts in `SQL/` after the schema is loaded.

### Option 2: Work directly from the analytics-ready fact table

If your goal is reporting, dashboarding, or ad hoc analysis, use:

- `CSV/consolidated_fact.csv`

This is the fastest way to start in Power BI, Excel, or an analytics database without rebuilding every relational table first.

### Power BI

1. Open `Solutions/PowerBI/Power_BI.pbix`.
2. Refresh or reconnect data sources if Power BI prompts for a local path or database connection.
3. Publish or extend the dashboard as needed.

## Important Notes

- The schema dump files were exported from a database named `olympics`.
- Some analytical SQL scripts use `USE sport_analysis_db;`.
- Before running the project end-to-end, update the `USE` statements so all scripts point to the same schema.
- MySQL 8+ is recommended because the query files use window functions such as `LEAD`, `LAG`, and `ROW_NUMBER`.
- Medal value `NA` is used as a category for non-medal outcomes.
- In athlete attributes, `0` appears in height and weight columns and should be treated as missing or unknown values during analysis.

## Why This Project Stands Out

This repository demonstrates more than dashboard creation. It shows a full analytics thought process:

- transforming raw sports data into a relational model
- designing an analytics-ready fact table
- answering domain questions with SQL
- preparing a reporting layer for business-friendly visualization

It is a strong portfolio project for roles involving:

- Data Analyst
- Business Intelligence Analyst
- SQL Analyst
- Sports Analytics Analyst
- Power BI Developer

## Suggested Next Improvements

If you want to extend this project further, strong next steps would be:

- add dashboard screenshots to this README
- document the exact Power BI pages and KPIs
- add a SQL script that creates the `consolidated_fact` table from the normalized schema
- include data quality checks for missing height, weight, and age
- add country-level ranking logic and medal share metrics
- publish the dashboard to Power BI Service and link it here

## Deliverables

- Normalized Olympic Games schema in MySQL dump format
- Analytics-ready consolidated fact table
- SQL solution scripts for multiple business questions
- Power BI dashboard file for interactive reporting

---

If you are using this project as a portfolio piece, the simplest story is:

> Built an Olympic Games analytics solution using MySQL and Power BI, modeled normalized sports data, created a consolidated fact table with 268K+ records, and answered participation, medal, gender, and country-performance questions through SQL and dashboard reporting.
