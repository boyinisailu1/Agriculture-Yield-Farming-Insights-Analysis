-- Business Analysis

-- Advanced SQL Analytics – Business Analysis, CASE WHEN, Conditional Aggregation & KPI Calculations
-- Simple explanation: Advanced SQL Analytics means using SQL to convert raw business data into meaningful insights, performance reports, KPIs, and business decisions.

-- Business question: How many crops have low, medium, and high yields?

SELECT Crop, CropYield,
CASE 
	WHEN CropYield IS NULL THEN 'Missing'
	WHEN CropYield < 100   THEN 'Low Yield'
	WHEN CropYield < 200   THEN 'Medium yield'
	ELSE "High Yield"
END AS CY_Category
FROM agriculture_data;

-- Example 2: Categorize RainFall

SELECT StateName, CropYield, 
CASE 
WHEN RainFall IS NULL THEN 'Missing'
WHEN RainFall < 50 THEN 'Low RainFall'
WHEN RainFall < 100 THEN 'Medium RainFall'
ELSE 'High RainFall'
END AS RainFall_Category
FROM agriculture_data;

-- Example 3: Categorize temperature
SELECT StateName, CropYield, temperature,
CASE 
WHEN temperature IS NULL THEN 'Missing'
WHEN temperature < 15 THEN 'Low RainFall'
WHEN temperature < 30 THEN 'Medium RainFall'
ELSE 'High RainFall'
END AS temperature_Category
FROM agriculture_data;


-- Example 4: Categorize soil pH
SELECT
    SoilType,
    pH,
    CASE
        WHEN pH IS NULL THEN 'Missing'
        WHEN pH < 0 OR pH > 14 THEN 'Invalid'
        WHEN pH < 6.5 THEN 'Acidic'
        WHEN pH <= 7.5 THEN 'Near Neutral'
        ELSE 'Alkaline'
    END AS Soil_PH_Category
FROM agriculture_data;






WITH StateFertilizer AS (
    SELECT
        StateName,
        SUM(FertilizerUsedkg) AS Total_Fertilizer
    FROM agriculture_data
    GROUP BY StateName
)
SELECT
    StateName,
    ROUND(Total_Fertilizer, 2) AS Total_Fertilizer,

    ROUND(
        100.0 * Total_Fertilizer /
        SUM(Total_Fertilizer) OVER (),
        2
    ) AS Contribution_Percentage

FROM StateFertilizer
ORDER BY Contribution_Percentage DESC;



-- Example 21: Agriculture Business Performance Report

SELECT StateName,
COUNT(*) AS VAlid_records,
COUNT(CropYield) AS Valid_CropYield,
ROUND(AVG(CropYield),2) AS Avg_Yield,
ROUND(MAX(CropYield),2) AS MAX_Yield,
ROUND(MIN(CropYield),2) AS MIN_Yield,
ROUND(AVG(RainFall),2) AS Avg_RF,
ROUND(AVG(temperature),2) AS Avg_temp,
ROUND(AVG(humidity),2) AS AVG_humidity,
ROUND(AVG(FertilizerUsedkg),2) AS AVG_Fertilizer,
ROUND(AVG(Pesticide_Usage_kg),2) AS AVG_Pesti,
ROUND(
100.0*SUM(
CASE 
WHEN CropYield >= 200 THEN 1
ELSE 0
END)
/ NULLIF(COUNT(CropYield), 0),2)
AS High_Yield_Percentage
FROM agriculture_data
GROUP BY StateName
ORDER BY Avg_Yield DESC;