

-- 1.	Retrieve all accident records. 
SELECT * FROM accidents_raw;

-- 2.	Display only Accident_ID, City, and Severity. 
SELECT accident_id, city, severity FROM accidents_raw;

-- 3.	Find all accidents that occurred in a specific city (e.g., Pune). 
SELECT * 
FROM accidents_raw 
WHERE city='Pune';

-- 4.	List accidents where Severity = 'Fatal'. 
SELECT * 
FROM accidents_raw 
WHERE severity = 'Fatal';

-- 5.	Sort accidents by Date in descending order. 
SELECT * 
FROM accidents_raw 
ORDER BY date DESC;

-- 6.	Display top 10 accidents with highest casualties. 
SELECT * 
FROM accidents_raw 
ORDER BY casualties DESC LIMIT 10;

-- 7.	Find accidents that occurred in rainy weather. 
SELECT * 
FROM accidents_raw 
WHERE weather LIKE 'Rain%';

-- 8.	Count total number of accidents. 
SELECT COUNT(*) AS total_accidents 
FROM accidents_raw;

-- 9.	Count number of accidents per city. 
SELECT city, COUNT(*) AS total_accidents 
FROM accidents_raw
GROUP BY city;

-- 10.	Find total casualties per state. 
SELECT state, SUM(casualties) AS total_casualties
FROM accidents_raw
GROUP BY state;

-- 11.	Find average casualties per accident. 
SELECT AVG(casualties) AS average_casualties 
FROM accidents_raw;


-- 12.	Find maximum casualties recorded in a single accident. 
SELECT MAX(casualties) AS maximum_casualties 
FROM accidents_raw;

-- 13.	Count accidents by severity (Fatal, Serious, Minor). 
SELECT severity, COUNT(*) AS total_accidents 
FROM accidents_raw 
GROUP BY severity;

-- 14.	Find number of accidents for each weather condition. 
SELECT weather, COUNT(*) AS total_accidents 
FROM accidents_raw 
GROUP BY weather;

-- 15.	Find cities with more than 10 accidents. 
SELECT city, COUNT(*) AS total_accidents
FROM accidents_raw
GROUP BY city HAVING COUNT(*) > 10;

-- 16.	Find total accidents for each vehicle type. 
SELECT vehicle_type, COUNT(*) AS total_accidents 
FROM accidents_raw 
GROUP BY vehicle_type;

-- 17.	Find average casualties for each road type. 
SELECT road_type, ROUND(AVG(casualties),2) AS avg_casualties 
FROM accidents_raw 
GROUP BY road_type;

-- 18.	Find accidents where casualties are greater than average casualties. 
SELECT accident_id, city, state, casualties 
FROM accidents_raw 
WHERE casualties > (SELECT AVG(casualties) FROM accidents_raw);

WITH avg_cte AS (
	SELECT AVG(casualties) AS avg_val 
	FROM accidents_raw
) 
SELECT accident_id, city, state, casualties 
FROM accidents_raw , avg_cte
WHERE casualties > avg_val;

-- 19.	Find city with highest number of accidents. 
SELECT city, COUNT(*) AS no_of_acci 
FROM accidents_raw 
GROUP BY  city ORDER BY no_of_acci DESC limit 1;

-- 20.	Find second highest casualties in a single accident. 
SELECT DISTINCT casualties 
FROM accidents_raw 
ORDER BY casualties DESC 
limit 1 OFFSET 1;

SELECT MAX(casualties) AS second_highest
FROM accidents_raw
WHERE casualties < (
    SELECT MAX(casualties) FROM accidents_raw
);

SELECT casualties
FROM (
    SELECT casualties,
           DENSE_RANK() OVER (ORDER BY casualties DESC) AS rnk
    FROM accidents_raw
) t
WHERE rnk = 2 ;

-- 21.	Find accidents where severity is above average severity (map Fatal > Serious > Minor). 

-- 22.	Categorize accidents based on casualties: 
-- •	High (>5), Medium (2–5), Low (<2) using CASE 
SELECT accident_id , 
CASE 
	WHEN casualties > 5 THEN 'High'
	WHEN casualties BETWEEN 2 AND 5  THEN 'Medium' 
	ELSE 'Low'  
END AS  category
FROM accidents_raw;
	
-- 23.	Find accidents that happened on same date in multiple cities. 
SELECT accident_id, city, date
FROM accidents_raw
WHERE date IN (
    SELECT date
    FROM accidents_raw
    GROUP BY date
    HAVING COUNT(DISTINCT city) > 1
);

-- 24.	Find accidents where cause is same as most frequent cause.  
SELECT accident_id, cause 
FROM accidents_raw 
WHERE cause = (
	SELECT cause 
	FROM accidents_raw 
	GROUP BY cause 
	ORDER BY count(*) DESC LIMIT 1
);


-- 25.	Rank accidents based on casualties using RANK(). 
SELECT accident_id, city, casualties,
	   RANK() OVER(PARTITION BY city ORDER BY casualties DESC) as rank_ 
FROM accidents_raw;


-- 26.	Find top 3 most dangerous cities (highest total casualties). 
SELECT city, SUM(casualties) AS total_casualties 
FROM accidents_raw 
GROUP BY city 
ORDER BY total_casualties DESC 
LIMIT 3;

-- 27.	Assign row number to accidents ordered by date. 
SELECT accident_id ,city ,date ,ROW_NUMBER() OVER(ORDER BY date DESC) AS row_number_ 
FROM accidents_raw;

-- 28.	Find cumulative casualties over time using SUM() OVER. 
SELECT accident_id, date, time, casualties,
       SUM(casualties) OVER(
           ORDER BY date, time
       ) AS cumulative_casualties
FROM accidents_raw;
-- 29.	Find most frequent accident cause using DENSE_RANK(). 
SELECT cause, total_accidents
FROM (
    SELECT cause, COUNT(*) AS total_accidents,
           DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
    FROM accidents_raw
    GROUP BY cause
) t
WHERE rnk = 1;

-- 30.	Use CTE to calculate total accidents per city and filter top 5 cities. 
WITH total_accidents AS (
	SELECT city, COUNT(*) AS total_accidents
    FROM accidents_raw 
    GROUP BY city 
)
select * 
FROM total_accidents 
ORDER BY total_accidents DESC
LIMIT 5;

-- 31.	Use CTE to find accidents above average casualties. 
WITH average_casualties AS(
		SELECT AVG(casualties) AS avg_val
        FROM accidents_raw
)
SELECT accident_id, casualties
FROM accidents_raw,average_casualties 
WHERE casualties > avg_val;

-- 32.	Use CTE to rank states by total casualties.
WITH total_casualties AS (
    SELECT state, SUM(casualties) AS total_casualties
    FROM accidents_raw 
    GROUP BY state
)
SELECT state, total_casualties,
       RANK() OVER (ORDER BY total_casualties DESC) AS rank_
FROM total_casualties;

-- 33.	Find the most dangerous combination of Weather + Road_Type. 
SELECT  weather, road_type , sum(casualties) AS total_casualties
FROM accidents_raw 
GROUP BY weather, road_type 
ORDER BY total_casualties DESC LIMIT 1;

-- 34.	Identify peak accident hour (based on Time). 

-- 35.	Find cities where fatal accidents are more than 50% of total accidents.
SELECT city,
       SUM(CASE WHEN severity = 'Fatal' THEN 1 ELSE 0 END) * 1.0 / COUNT(*) AS fatal_ratio
FROM accidents_raw 
GROUP BY city
HAVING SUM(CASE WHEN severity = 'Fatal' THEN 1 ELSE 0 END) * 1.0 / COUNT(*) > 0.5;

-- 36.	Find states with increasing trend in accidents over time. 
SELECT state, count(*) AS no_of_accidents FROM accidents_raw group by state order by no_of_accidents;

-- 37.	Detect duplicate accident patterns (same date, city, cause). 


-- 38.	Find probability of accident severity given weather condition. 
SELECT weather,
       severity,
       COUNT(*) * 1.0 / SUM(COUNT(*)) OVER (PARTITION BY weather) AS probability
FROM accidents_raw
GROUP BY weather, severity;

-- 39.	Which factor contributes most to fatal accidents? 
SELECT factor_type, factor_value, total
FROM (
    SELECT 'Weather' AS factor_type, weather AS factor_value, COUNT(*) AS total
    FROM accidents_raw
    WHERE severity = 'Fatal'
    GROUP BY weather

    UNION ALL

    SELECT 'Road' AS factor_type, road_type, COUNT(*)
    FROM accidents_raw
    WHERE severity = 'Fatal'
    GROUP BY road_type

    UNION ALL

    SELECT 'Vehicle' AS factor_type, vehicle_type, COUNT(*)
    FROM accidents_raw
    WHERE severity = 'Fatal'
    GROUP BY vehicle_type
) t
ORDER BY total DESC
LIMIT 1;

-- 40.	Which vehicle type causes maximum casualties? 
SELECT vehicle_type, SUM(casualties) AS total_casualties 
FROM accidents_raw 
GROUP BY vehicle_type 
ORDER BY total_casualties DESC
LIMIT 1;
