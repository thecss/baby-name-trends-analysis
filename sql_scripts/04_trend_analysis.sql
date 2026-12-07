/* ============================================================
   FILE NAME: 04_trend_analysis.sql

   OBJECTIVE:
   Analyze baby name popularity and trends across years,
   decades, genders, and geographical regions.

   1. Track changes in name popularity.
   2. Compare popularity across decades.
   3. Compare popularity across regions.
   4. Explore unique names in the dataset.
   ============================================================ */
   
-- 1. TRACK CHANGES IN NAME POPULARITY   
-- a. Identify the overall most popular boy and girl names.
WITH names_total AS (SELECT Gender,Name, SUM(Births) AS total_births
FROM names
WHERE LOWER(TRIM(Name)) <> 'unknown'
GROUP BY Gender,Name),

ranks_names AS (SELECT Gender ,Name, total_births,RANK() OVER (PARTITION BY Gender ORDER BY total_births DESC) AS ranks
FROM names_total)

SELECT  Gender ,Name,total_births, ranks
FROM ranks_names
WHERE ranks=1;


-- b.Track the yearly popularity rankings of the overall most popular boy and girl names.
WITH names_total AS (SELECT Year,Name,Gender,SUM(Births) AS total_births
FROM names
WHERE LOWER(TRIM(Name)) <> 'unknown'
GROUP BY Year,Name, Gender),

names_rank AS (SELECT Year,Name,Gender, total_births,
RANK() OVER (PARTITION BY Gender,Year ORDER BY total_births DESC) AS ranks
FROM names_total)

SELECT Year, Gender, Name, total_births, ranks
FROM names_rank
WHERE (Name="Jessica" AND Gender = 'F') OR (Name="Michael" AND Gender = 'M')
ORDER BY Year ASC;


-- c.Find the names with the biggest improvements in popularity rankings between the first and last years.
WITH names_total AS (SELECT Year,Name,Gender,SUM(Births) AS total_births
FROM names
WHERE LOWER(TRIM(Name)) <> 'unknown'
GROUP BY Year,Name, Gender),

names_rank AS (SELECT Year,Name,Gender, total_births,
RANK() OVER (PARTITION BY Gender,Year ORDER BY total_births DESC) AS ranks
FROM names_total),

year_ranks AS (SELECT Name,Gender,MAX(CASE WHEN Year=1980 THEN ranks END) rank_1980,
MAX(CASE WHEN Year=2009 THEN ranks END) rank_2009
FROM names_rank
WHERE Year IN (1980, 2009)
GROUP BY Name,Gender
HAVING COUNT(DISTINCT Year) = 2)

SELECT Name, Gender, rank_1980,rank_2009, CAST(rank_1980 AS SIGNED) - CAST(rank_2009 AS SIGNED) AS rank_improvement
FROM year_ranks
ORDER BY rank_improvement DESC;

-- 2. COMPARE POPULARITY ACROSS DECADES
-- a. Find the three most popular boy and girl names for each year.
WITH names_total AS (SELECT Year,Name,Gender,SUM(Births) AS total_births
FROM names
WHERE LOWER(TRIM(Name)) <> 'unknown'
GROUP BY Year,Name, Gender),

names_rank AS (SELECT Year,Name,Gender, total_births,
RANK() OVER (PARTITION BY Gender,Year ORDER BY total_births DESC) AS ranks
FROM names_total)

SELECT * 
FROM names_rank
WHERE ranks<=3
ORDER BY Year,Gender,ranks;

-- b.Find the three most popular boy and girl names for each decade.
WITH names_total AS (SELECT FLOOR(Year/10)*10 AS decade,Name,Gender,SUM(Births) AS total_births
FROM names
WHERE LOWER(TRIM(Name)) <> 'unknown'
GROUP BY FLOOR(Year/10)*10,Name, Gender),

names_rank AS (SELECT decade,Name,Gender, RANK() OVER(PARTITION BY Gender,decade ORDER BY total_births DESC)AS ranks
FROM names_total)

SELECT  decade,Name,Gender,ranks
FROM names_rank 
WHERE ranks<=3
ORDER BY decade, gender,ranks;

-- 3.COMPARE POPULARITY ACROSS REGIONS
-- a.Calculate the total number of births in each region.
WITH regions_t AS (SELECT Name,Gender,Births,n.State,(CASE WHEN n.State="Mi" THEN "Midwest" ELSE r.Region END) AS Region
FROM names n
LEFT JOIN regions r
ON n.State=r.State
WHERE LOWER(TRIM(n.Name)) <> 'unknown')

SELECT Region,  SUM(Births) AS total_births
FROM regions_t
GROUP BY Region;


-- b.Find the three most popular boy and girl names within each region.
WITH regions_t AS (SELECT Name,Gender,Births,n.State,(CASE WHEN n.State="Mi" THEN "Midwest" ELSE r.Region END) AS Region
FROM names n
LEFT JOIN regions r
ON n.State=r.State
WHERE LOWER(TRIM(n.Name)) <> 'unknown'),

regions_births AS (SELECT Region, Gender,Name, SUM(Births) AS total_births
FROM regions_t
GROUP BY Region,Gender,Name),

regions_ranks AS (SELECT Region,Gender, Name,total_births, RANK() OVER (PARTITION BY Region,Gender ORDER BY total_births DESC) AS ranks
FROM regions_births)

SELECT Region,Gender,Name,ranks
FROM regions_ranks
WHERE ranks<=3
ORDER BY Region,Gender, ranks;

-- 4.EXPLORE UNIQUE NAMES IN THE DATASET
-- a.Find the ten most popular androgynous names.
WITH names_t AS (SELECT Name, COUNT(DISTINCT Gender) AS gender_count,SUM(Births) AS total_births
FROM names
WHERE LOWER(TRIM(Name)) <> 'unknown'
GROUP BY Name
HAVING COUNT(DISTINCT Gender)=2),

ranks_t AS (SELECT Name,total_births,
RANK() OVER(ORDER BY total_births DESC) AS ranks
FROM names_t)

SELECT *
FROM ranks_t
WHERE ranks<=10
ORDER BY ranks;

-- b.Identify the most popular shortest name.
SELECT
   Name, SUM(Births) AS total_births
FROM names
WHERE LOWER(TRIM(Name)) <> 'unknown' AND CHAR_LENGTH(Name)= (SELECT
    MIN(CHAR_LENGTH(Name)) FROM names
WHERE LOWER(TRIM(Name)) <> 'unknown')
GROUP BY Name
ORDER BY total_births DESC
LIMIT 1;

-- c.Identify the most popular longest name.
SELECT
   Name, SUM(Births) AS total_births
FROM names
WHERE LOWER(TRIM(Name)) <> 'unknown' AND CHAR_LENGTH(Name)= (SELECT
    MAX(CHAR_LENGTH(Name)) FROM names
WHERE LOWER(TRIM(Name)) <> 'unknown')
GROUP BY Name
ORDER BY total_births DESC
LIMIT 1;
