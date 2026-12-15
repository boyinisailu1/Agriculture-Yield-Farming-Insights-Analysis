SELECT * FROM agriculture_analysis.agriculture_data;

ALTER TABLE agriculture_data DROP MyUnknownColumn;

-- SQL Lesson 2: SELECT, WHERE, DISTINCT, ORDER BY & LIMIT

-- Business question: Which agricultural records have a crop yield greater than 5,000?

SELECT Statename, COUNT(CropYield) AS Cnt
FROM agriculture_data
WHERE CropYield > 5400
GROUP BY Statename
ORDER BY Cnt DESC;

-- Which state has less crop yield of 10 states
select StateName, COUNT(CropYield) cntCY
FROM agriculture_data
WHERE CropYield<=2000
group by StateName
order by cntCY asc 
LIMIT 10;


SELECT SoilType, count(SoilType) Soilt
FROM agriculture_data
WHERE StateName = 'Kerala'
group by SoilType;


-- Find records where rainfall is below 1,000:

SELECT Statename, count(rainfall) rf
from agriculture_data
where rainfall < 1000
group by StateName
order by rf asc
LIMIT 10;

-- Find records where crop is Arecanut:

SELECT * FROM agriculture_data
WHERE crop = 'Arecanut';