-- Advanced Data Cleaning Using SQL (MySQL)
-- Simple explanation: Data Cleaning is the process of identifying and correcting missing values, duplicate records, incorrect data types, inconsistent text, and invalid data before performing analysis.

-- In real companies, Data Analysts spend significant time cleaning and validating datasets before creating reports and dashboards.


-- 1. Identify Missing Values (NULL)
-- Simple explanation: NULL means a value is missing or unknown in a database.
SELECT * 
FROM agriculture_data
WHERE StateName IS NULL;

SELECT * FROM agriculture_data
WHERE CropYield IS NULL;

SELECT * FROM agriculture_data
WHERE Crop IS NULL;

SELECT * FROM agriculture_data
WHERE humidity IS NULL;

SELECT * FROM agriculture_data
WHERE RainFall IS NULL;

-- Example 2: Count missing CropYield values.
SELECT 
COUNT(*) Allrecords,
COUNT(CropYield) Cnt_CropY,
COUNT(*) - COUNT(CropYield) Missvalues
FROM agriculture_data;


SELECT
COUNT(*) - COUNT(RainFall) CntRainFall
FROM agriculture_data;


-- Example 3: Check missing values across important columns.

SELECT
	COUNT(*) AS ALL_Rows,
    
    COUNT(*) - COUNT(StateName) AS Missing_State,
    COUNT(*) - COUNT(Season) AS Missing_Season,
    COUNT(*) - COUNT(Crop) AS Missing_Crop,
    COUNT(*) - COUNT(CropYield) AS Missing_Yield,
    COUNT(*) - COUNT(RainFall) AS Missing_Rainfall,
    COUNT(*) - COUNT(temperature) AS Missing_Temperature,
    COUNT(*) - COUNT(SoilType) AS Missing_Soil
FROM agriculture_data;


-- 2. Handle Missing Values Using COALESCE()
-- Simple explanation: COALESCE() returns the first non-NULL value from the supplied expressions.

-- Example 4: Replace missing rainfall with 0 in query output.

SELECT StateName, Crop, Cropyield, RainFall,
COALESCE(RainFall, 0) as Fill_RF
FROM agriculture_data;

-- Example 5: Replace missing crop names with 'Unknown'.

SELECT StateName, Crop, Cropyield, RainFall,
COALESCE(Crop, "Unknown") AS Crop_Fill
FROM agriculture_data;


SELECT StateName 
FROM agriculture_data
group by StateName
having COUNT(*) > 0;

-- Example 7: Find exact duplicate rows across your 25 columns.
SELECT
    StateName,
Season,
Nitrogen,
Phosphorus,
Potassium,
RainFall,
humidity,
temperature,
CropYield,
RainfallTemperature,
HumidityTemperature,
NPKRatio,
WeatherIndex,
Crop,
pH,
SoilType,
IrrigationMethod,
FertilizerUsedkg,
Pesticide_Usage_kg,
Soil_Moisture,
Sunshine_hours,
Wind_speed,
Altitude_m,
Organic_Carbon,
Soil_Texture,
    COUNT(*) AS Duplicate_Count
FROM agriculture_data
GROUP BY
        StateName,
Season,
Nitrogen,
Phosphorus,
Potassium,
RainFall,
humidity,
temperature,
CropYield,
RainfallTemperature,
HumidityTemperature,
NPKRatio,
WeatherIndex,
Crop,
pH,
SoilType,
IrrigationMethod,
FertilizerUsedkg,
Pesticide_Usage_kg,
Soil_Moisture,
Sunshine_hours,
Wind_speed,
Altitude_m,
Organic_Carbon,
Soil_Texture
HAVING COUNT(*) > 1;

-- 5. Clean Text Data Using TRIM()
-- Simple explanation: TRIM() removes unnecessary spaces from the beginning and end of text.

-- Example 9: Find crop names with extra spaces.
SELECT
    Crop,
    TRIM(Crop) AS Cleaned_Crop
FROM agriculture_data
WHERE Crop <> TRIM(Crop);


-- Example 10: Display cleaned state names.
SELECT
    TRIM(StateName) AS Cleaned_State
FROM agriculture_data;


SELECT
    Crop,
    CropYield,
    CASE
        WHEN CropYield IS NULL THEN 'Missing'
        WHEN CropYield < 0 THEN 'Invalid'
        WHEN CropYield < 100 THEN 'Low Yield'
        WHEN CropYield < 200 THEN 'Medium Yield'
        ELSE 'High Yield'
    END AS Yield_Category
FROM agriculture_data;


-- Example 17: Validate pH values.
SELECT StateName, Crop, CropYield, Ph, 
CASE 
WHEN pH IS NULL THEN 'Missing'
        WHEN pH < 0 OR pH > 14 THEN 'Invalid'
    ELSE 'Valid'
    END AS Check_PH
FROM agriculture_data;
