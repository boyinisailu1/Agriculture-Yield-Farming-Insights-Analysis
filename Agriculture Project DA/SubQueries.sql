-- Example: Find agriculture records where rainfall is greater than the average rainfall.
SELECT * 
FROM agriculture_data
WHERE RainFall > (
SELECT avg(RainFall) 
FROM agriculture_data);

-- Find records with the maximum temperature:
SELECT * 
FROM agriculture_data
WHERE temperature = ( 
SELECT MAX(temperature) 
FROM agriculture_data);

-- Find records with the minimum rainfall:
SELECT * 
FROM agriculture_data
WHERE RainFall = (
SELECT MIN(RainFall) 
FROM agriculture_data);


-- Example 2: Find records from states having average crop yield above 100.
SELECT StateName, Crop, CropYield
FROM agriculture_data
WHERE StateName IN ( 
SELECT StateName 
FROM agriculture_data
HAVING CropYield > 3000);

-- Example 3: Find crops with maximum crop yield.

SELECT StateName, Crop, CropYield
FROM agriculture_data
WHERE CropYield = (
SELECT max(CropYield) 
FROM agriculture_data
);


-- Example 4: Find crops whose average yield is greater than the overall average yield.
SELECT StateName, Crop, ROUND(AVG(CropYield),2) Average_Yield
FROM agriculture_data
-- WHERE Crop = 'Banana'
group by Crop, StateName
having AVG(CropYield) > (
SELECT AVG(CropYield) 
FROM agriculture_data
);


-- Example 5: Find the top 5 states based on average crop yield.
SELECT * 
FROM (
SELECT StateName, ROUND(Avg(CropYield),2) as Average_Yield
FROM agriculture_data
group by StateName
) AS StateSummary
order by Average_Yield DESC 
LIMIT 10;

