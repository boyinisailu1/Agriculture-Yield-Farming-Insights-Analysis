-- Query 1: Top 10 performing states

SELECT StateName,
ROUND(AVG(CropYield),2) AS Avg_CY,
ROUND(MAX(CropYield),2) AS MAX_CY
FROM agriculture_data
GROUP BY StateName
order by Avg_CY DESC
LIMIT 10;

-- Query 2: Top 10 crops by average yield
SELECT Crop,
ROUND(AVG(CropYield),2) AS Avg_CY
FROM agriculture_data
group by Crop
order by Avg_CY DESC 
LIMIT 10;


-- Query 3: State-wise agricultural records
SELECT StateName,
COUNT(*) AS All_Records
FROM agriculture_data
group by StateName
order by All_Records DESC
LIMIT 10;

-- Query 4: Lowest-performing crops

SELECT StateName, Crop,
ROUND(AVG(Cropyield),2) AS Avg_Crop_Yield
FROM agriculture_data
group by StateName, Crop
order by Avg_Crop_Yield ASC
LIMIT 10;



-- 2. Business Case Study 2 – Seasonal Analysis

-- Query 5: Average crop yield by season
SELECT
    Season,
    COUNT(*) AS Total_Records,
    ROUND(AVG(CropYield), 2) AS Average_Yield
FROM agriculture_data
GROUP BY Season
ORDER BY Average_Yield DESC;


-- Query 6: Compare crops across seasons

SELECT Season, Crop,
ROUND(AVG(CropYield),2) AS Avg_CpY
FROM agriculture_data
group by Season, Crop
order by Crop, Avg_CpY DESC;

-- Query 7: Find the best-performing crop in each season
WITH SeasonalPerformance AS (
    SELECT
        Season,
        Crop,
        AVG(CropYield) AS Average_Yield
    FROM agriculture_data
    GROUP BY Season, Crop
),
RankedCrops AS (
    SELECT
        Season,
        Crop,
        Average_Yield,
        DENSE_RANK() OVER (
            PARTITION BY Season
            ORDER BY Average_Yield DESC
        ) AS Crop_Rank
    FROM SeasonalPerformance
)
SELECT *
FROM RankedCrops
WHERE Crop_Rank = 1;