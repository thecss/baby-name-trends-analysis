/* ============================================================
   FILE NAME: 02_data_exploration.sql

   OBJECTIVE:
   1. Understand the structure of the dataset.
   2. Explore records, names, years, states, and regions.
   3. Check for missing and invalid values.
   4. Identify duplicate records.
   ============================================================ */
   
-- Preview names table
SELECT * 
FROM names
LIMIT 10;

-- Preview region table 
SELECT *
FROM regions
LIMIT 5;

-- Count the total records in the names table.
SELECT COUNT(*) AS total_records
FROM names;

-- Count the total records in the regions table.
SELECT COUNT(*) AS total_records
FROM regions;

-- Inspect the structure of the names table.
DESCRIBE names;

-- Inspect the structure of the regions table.
DESCRIBE regions; 

-- Count the number of unique baby names.
SELECT COUNT(DISTINCT Name) AS total_unique_names
FROM names;

-- Count the number of unique years in the dataset.
SELECT COUNT(DISTINCT Year) AS total_unique_years
FROM names;

-- Count the number of unique states in the regions table.
SELECT COUNT(DISTINCT State) AS total_unique_states
FROM regions;

-- Count the number of unique geographical regions.
SELECT COUNT(DISTINCT Region) AS total_unique_regions
FROM regions;

-- Count how many records exist for each baby name.
SELECT Name, COUNT(*) AS name_freq
FROM names
GROUP BY Name
ORDER BY name_freq DESC;

-- Count the number of states belonging to each region.
SELECT Region, COUNT(*) AS states_total
FROM regions
GROUP BY Region
ORDER BY states_total DESC;

-- Identify the earliest and latest years available.
SELECT MIN(Year) AS starting_year, MAX(Year) AS ending_year,  MAX(Year) - MIN(Year) AS year_range
FROM names;

-- Identify the distinct gender values
SELECT DISTINCT Gender
FROM names;

-- Identify the distinct region values
SELECT DISTINCT Region
FROM regions;


-- Check for NULL values in the names table
SELECT
	COUNT(*) AS total_rows,
	COUNT(*) - COUNT(Gender) AS gender_nulls,
	COUNT(*) - COUNT(Name) AS name_nulls,
	COUNT(*) - COUNT(Year) AS year_nulls,
	COUNT(*) - COUNT(Births) AS births_nulls
FROM names;

-- Check for NULL values in the regions table
SELECT 
COUNT(*) AS total_rows,
COUNT(*)- COUNT(State) AS state_nulls,
COUNT(*) - COUNT(Region) AS region_nulls
FROM regions;

-- Check for NULL, blank, and invalid placeholder values in the names table
SELECT 
COUNT(*) AS total_rows,
SUM(CASE WHEN Gender IS NULL OR TRIM(Gender) = '' OR LOWER(Gender) IN ('n/a', 'null', 'none', 'unknown', '-') THEN 1 ELSE 0 END) AS gender_nulls,
SUM(CASE WHEN Name IS NULL OR TRIM(Name) = '' OR LOWER(Name) IN ('n/a', 'null', 'none', 'unknown', '-') THEN 1 ELSE 0 END) AS name_nulls,
SUM(CASE WHEN Year IS NULL OR TRIM(Year) = '' OR LOWER(Year) IN ('n/a', 'null', 'none', 'unknown', '-') THEN 1 ELSE 0 END) AS year_nulls,
SUM(CASE WHEN Births IS NULL OR TRIM(Births) = '' OR LOWER(Births) IN ('n/a', 'null', 'none', 'unknown', '-') THEN 1 ELSE 0 END) AS births_nulls
FROM names ;

-- Retrieve records containing missing or invalid baby names
SELECT *
FROM names
WHERE Name IS NULL OR TRIM(Name) = '' OR LOWER(Name) IN ('n/a', 'null', 'none', 'unknown', '-');

-- Check for NULL, blank, and invalid placeholder values in the regions table
SELECT 
COUNT(*) AS total_rows,
SUM(CASE WHEN State IS NULL OR TRIM(State) = '' OR LOWER(State) IN ('n/a', 'null', 'none', 'unknown', '-') THEN 1 ELSE 0 END) AS state_nulls,
SUM(CASE WHEN Region IS NULL OR TRIM(Region) = '' OR LOWER(Region) IN ('n/a', 'null', 'none', 'unknown', '-') THEN 1 ELSE 0 END) AS region_nulls
FROM regions;

-- Identify duplicate records in the names table
SELECT State,Gender,Name,Year,COUNT(*) AS duplicate_count
FROM names
GROUP BY State,Gender,Name,Year
HAVING COUNT(*) > 1;

-- Identify duplicate records in the regions table
SELECT State,Region,COUNT(*) AS duplicate_count
FROM regions
GROUP BY  State,Region
HAVING COUNT(*) > 1;
