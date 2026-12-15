-- Window Function
-- Simple explanation: Window Functions perform calculations across a group of related rows without combining them into a single row.

-- They are extremely important for Data Analyst jobs, SQL interviews, business reporting, and real-world data analysis.

-- 1. Window Function Syntax
-- SELECT
--     column_name,
--     WINDOW_FUNCTION() OVER (
--         PARTITION BY column_name
--         ORDER BY column_name
--     ) AS result
-- FROM agriculture_data;


SELECT 
StateName, 
Crop, 
ROUND(Avg(CropYield) OVER( partition by Crop),2) AS Avearge_CY
FROM agriculture_data
order by Avearge_CY DESC;


-- Example 1: Give each agricultural record a row number.

SELECT StateName, Crop, CropYield,
ROW_NUMBER() OVER( order by CropYield DESC) AS RN_CY
FROM agriculture_data;

SELECT StateName, Crop, CropYield,
RANK() OVER( partition by StateName order by CropYield DESC) RK_State
FROM agriculture_data;

SELECT StateName, Crop, CropYield, 
DENSE_RANK() OVER ( partition by  StateName order by CropYield DESC) DSN_RK
FROM agriculture_data;



-- CTE + Window Function
-- Business use: Identify the three highest-yielding records in every state.

WITH CTE_WF AS (
SELECT Statename, Crop, CropYield,
ROW_NUMBER() OVER ( 
partition by StateName order by CropYield DESC
) AS State_CY
FROM agriculture_data
)
SELECT * FROM CTE_WF
WHERE State_CY <= 3;


WITH CTE_Rk AS (
SELECT StateName, Crop, CropYield,
RANK() OVER ( partition by StateName order by CropYield DESC ) AS Rnk
FROM agriculture_data
)
SELECT * FROM CTE_Rk
WHERE Rnk <= 3
LIMIT 10;

-- Example 4: Rank states based on average crop yield.

WITH StateYield AS (
    SELECT
        StateName,
        ROUND(AVG(CropYield),2) AS Avg_Yield
    FROM agriculture_data
    GROUP BY StateName
)
SELECT
    StateName,
    Avg_Yield,
    DENSE_RANK() OVER (
        ORDER BY Avg_Yield DESC
    ) AS State_Rank
FROM StateYield;


-- Example 5: Compare current crop yield with the previous record.

SELECT StateName, Crop, CropYield,
LAG(Cropyield) OVER(partition by StateName order by CropYield) AS Previous_Yield
FROM agriculture_data;

-- Example 6: Calculate the difference between current and previous crop yield.
WITH Previous_CropYield AS (
SELECT StateName, Crop, Cropyield, 
LAG(CropYield) OVER( 
partition by StateName 
order by CropYield DESC
) AS Previous_Yield
FROM agriculture_data
)
SELECT StateName, Crop, Cropyield, CropYield - Previous_Yield AS Compare
FROM Previous_CropYield;


-- Example 7: Find the next crop yield in the ordered records.
SELECT StateName, Crop, CropYield,
LEAD(Cropyield) OVER( partition by StateName order by CropYield) AS Compare_Yield
FROM agriculture_data;


-- Simple explanation: Returns the first value in a specified window.
SELECT
    StateName,
    Crop,
    CropYield,
    FIRST_VALUE(CropYield) OVER (
        PARTITION BY StateName
        ORDER BY CropYield DESC
    ) AS Highest_Yield
FROM agriculture_data;


-- Simple explanation: Returns the last value in a specified window frame.
SELECT
    StateName,
    Crop,
    CropYield,
    LAST_VALUE(CropYield) OVER (
        PARTITION BY StateName
        ORDER BY CropYield DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS Lowest_Yield
FROM agriculture_data;

