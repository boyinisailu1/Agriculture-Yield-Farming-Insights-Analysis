SELECT COUNT(Crop) cntCrp from agriculture_data;

-- Count records with a non-NULL crop value:
SELECT COUNT(Crop) CntNonNullCrop
FROM agriculture_data;


-- Total fertilizer used
SELECT SUM(FertilizerUsedkg) frtlzr
FROM agriculture_data;

SELECT
    COUNT(*) AS total_records,
    SUM(fertilizerusedkg) AS total_fertilizer,
    AVG(cropyield) AS average_yield,
    MIN(cropyield) AS minimum_yield,
    MAX(cropyield) AS maximum_yield
FROM agriculture_data;



SELECT StateName, ROUND(AVG(CropYield),2) AvgCY
FROM agriculture_data
GROUP BY StateName
order by AvgCY desc;


SELECT
    crop,
    COUNT(*) AS total_records,
    ROUND(AVG(cropyield),2) AS average_yield,
    MAX(cropyield) AS highest_yield,
    MIN(cropyield) AS lowest_yield
FROM agriculture_data
GROUP BY crop;

