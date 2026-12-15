-- Common Table Expressions (CTEs)
-- Simple explanation: A CTE (Common Table Expression) is a temporary named result set that you create using WITH and use inside your main SQL query.

-- CTEs help make complex SQL queries easier to read, understand, debug, and maintain.
-- 1. Basic CTE syntax
 
--  WITH CTE_Name AS (
--     SELECT column1, column2
--     FROM table_name
-- )
-- SELECT *
-- FROM CTE_Name;


-- There are two parts:
-- 1. WITH: Creates the temporary result.
-- 2. Main query: Uses the temporary result.

-- Example 1: Find crops with yield greater than 150.
WITH HighYield AS (
SELECT StateName, Crop, MAX(CropYield) AvgYield
FROM agriculture_data
WHERE CropYield > 150
group by StateName, Crop
order by AvgYield DESC
)
SELECT *
FROM HighYield;


-- Example 2: Calculate average crop yield.
WITH AvgCropY AS (
SELECT StateName, Crop, ROUND(avg(CropYield),2) Average_Crop_Yield
FROM agriculture_data
group by StateName, Crop
)
SELECT * FROM AvgCropY;


-- Example 3: Find states with average yield greater than 150.
WITH Avg_CropYield AS (
SELECT StateName, ROUND(AVG(CropYield),2) Avg_Yield
FROM agriculture_data
group by StateName
) 
SELECT * 
FROM Avg_CropYield
WHERE Avg_Yield > 4000
order by Avg_Yield DESC;



-- Business scenario: Identify states with better agricultural performance.
-- Example 4: Calculate average yield for each crop.

WITH Agri_perfor AS (
SELECT StateName, Crop,
	ROUND(AVG(CropYield),2) Avg_CropY,
    ROUND(MAX(CropYield),2) Max_CropY,
    ROUND(MIN(CropYield),2) MIN_CropY
    FROM agriculture_data
    group by StateName, Crop
    )
    SELECT * 
    FROM Agri_perfor
    order by Avg_CropY DESC;
    
--     Example 5: Find states with average rainfall above 100.

WITH Avg_RF AS (
SELECT StateName, ROUND(AVG(RainFall),2) AVG_RF
FROM agriculture_data
group by StateName
)
SELECT * 
FROM Avg_RF
WHERE AVG_RF > 100
order by AVG_RF DESC;


-- Example 6: Find crops with average yield above 2000.
WITH AVGCropYield AS (
SELECT StateName, Crop, ROUND(AVG(CropYield),2) Average_CrpYield
FROM agriculture_data
group by Crop, StateName
)
SELECT *
FROM AVGCropYield
WHERE Average_CrpYield > 2000
order by Average_CrpYield DESC;

-- Example 7: Compare average crop yield and average rainfall by state. using Multiple CTE
WITH Avg_Yield AS (
SELECT StateName, ROUND(AVG(CropYield),2) Average_Yield
FROM agriculture_data
group by StateName, Crop
),

Avg_RF AS(
SELECT StateName, ROUND(Avg(RainFall),2) Average_RF
FROM agriculture_data
group by StateName
)

SELECT 
Y.StateName,
Y.Average_Yield,
R.Average_RF
FROM Avg_Yield Y
JOIN Avg_RF R
ON Y.StateName = Y.StateName
order by Average_Yield DESC, Average_RF DESC;