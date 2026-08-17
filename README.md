# Roblox Africa Operations Analytics

## Business Question
How can Roblox Africa's operations team use workforce, department, health, and 
finance data to identify performance gaps and support data-driven staffing decisions 
across departments?

## Project Overview
This project analyzes workforce operations data across 7 raw datasets (employee, 
department, health, education, finance, and performance data), transforms and loads 
it into a relational MySQL database with an enforced star schema, and surfaces 
insights through an interactive Power BI dashboard.

## Pipeline
1. **Data Cleaning (Python/pandas)** — Cleaned and standardized 7 raw Excel datasets, 
   handling missing values, inconsistent formatting, and type mismatches.
2. **Database Load (SQLAlchemy → MySQL)** — Loaded cleaned data into a star-schema 
   MySQL database (`roblox_workforce_db`) with enforced referential integrity via 
   foreign keys.
3. **SQL Views** — Built reusable views (`create_views.sql`) to support Power BI 
   reporting without exposing raw joins.
4. **Power BI Dashboard** — Connected to MySQL and built a multi-page interactive 
   dashboard for stakeholder reporting.

   ## Entity-Relationship Diagram
![ER Diagram](docs/ER_diagram.png)

## Challenges & Decisions
- **SQLAlchemy connection string failures**: Special characters in the MySQL 
  password broke the connection string. Resolved by URL-encoding credentials before 
  passing them into the engine string.
- **Foreign key constraints blocked by default column types**: pandas' `to_sql()` 
  defaulted several key columns to `TEXT`, which MySQL does not allow as foreign 
  keys. Resolved by explicitly mapping dtypes (`dtype={}` parameter) before loading, 
  ensuring ID columns matched as `INT`/`VARCHAR` with defined lengths.
- **Orphaned foreign keys from partial pipeline runs**: Interrupted or partial script 
  runs left child records referencing deleted parent rows. Resolved by adding 
  cleanup/validation steps before final load, and rebuilding foreign key constraints 
  only after confirming referential integrity.
- **Database reset strategy**: Used a DROP/recreate database approach during 
  development to guarantee a clean state on each run, given the capstone deadline. 
  In a production setting, idempotent upserts (`INSERT ... ON DUPLICATE KEY UPDATE`) 
  would be the safer alternative to avoid destructive resets on a live database.

## Tech Stack
- Python (pandas, SQLAlchemy)
- MySQL
- Power BI

## Repository Structure

data/       Raw Excel datasets (7 files)
sql/        Cleaning script, view/join scripts, schema export
powerbi/    Power BI dashboard (.pbix)
docs/       Stakeholder presentation, ER diagram

## Author
Thomas Munyambu Mutua — Credit Analyst, Watu Credit  
[GitHub: ThomasM524](https://github.com/ThomasM524)