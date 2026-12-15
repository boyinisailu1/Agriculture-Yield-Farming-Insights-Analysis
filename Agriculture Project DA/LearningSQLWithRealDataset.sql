-- Business question: Find agricultural records where crop yield is greater than 5,000 AND rainfall is greater than 1,500.
SELECT Crop, CropYield
FROM agriculture_data
WHERE CropYield > 5000 AND RainFall> 1500;

-- Find Arecanut records in Kerala.

SELECT *
FROM agriculture_data
WHERE Crop = 'Arecanut' AND StateName = 'Kerala';


-- Business question: Find agricultural records belonging to Kerala OR Assam.

SELECT * FROM agriculture_data
WHERE StateName = 'Kerala' OR StateName = 'Assam';


-- Find records where irrigation is Drip OR Sprinkler.

SELECT * FROM agriculture_data
WHERE IrrigationMethod  = 'Drip' OR 'Sprinkler';

-- Business question: Find all records where the irrigation method is NOT Rainfed.

SELECT * FROM agriculture_data
WHERE NOT IrrigationMethod = 'Rainfed';

SELECT *
FROM agriculture_data
WHERE IrrigationMethod != 'Rainfed';


-- Business question: Find records from Kerala, Assam and Tamil Nadu.

SELECT * FROM agriculture_data
WHERE StateName = 'Kerala' 
OR StateName = 'Assam'
OR StateName = 'Tamil Nadu';



SELECT * FROM agriculture_data
WHERE StateName IN (
'Kerala',
'Assam',
'Tamil Nadu'
)
order by CropYield;

-- Business question: Find records where rainfall is between 1,000 and 2,000.
SELECT * FROM agriculture_data
WHERE rainfall between 1000 AND 2000;


-- 6. LIKE Operator
-- Simple explanation: LIKE searches for text patterns in a column.

-- It is particularly useful when you don't know the complete value.

-- There are two important wildcards:
-- Wildcard	Meaning
-- %	Zero or more characters
-- _	Exactly one character

-- Example 1: Names starting with a letter
-- Find states starting with 'K'.



SELECT distinct StateName
FROM agriculture_data
WHERE StateName LIKE 'K%';

SELECT distinct Crop
FROM agriculture_data
WHERE Crop LIKE 'S%';


-- Example 2: Names ending with a letter
SELECT distinct StateName
from agriculture_data
WHERE StateName LIKE '%A';

select distinct statename
from agriculture_data
where crop LIKE '%rice%';

SELECT distinct StateName
FROM agriculture_data
WHERE StateName = '_________'; # It displays excat no. of underscore matched name 


SELECT
    statename,
    crop,
    cropyield
FROM agriculture_data
WHERE statename IN (
    'Kerala',
    'Tamil Nadu',
    'West Bengal'
)
AND cropyield > 4000;

