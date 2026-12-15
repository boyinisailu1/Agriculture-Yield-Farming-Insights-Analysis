CREATE DATABASE Agriculture_Analysis;
USE Agriculture_Analysis;

CREATE TABLE agriculture_data (
    record_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    state_name VARCHAR(100),
    season VARCHAR(50),
    nitrogen INT,
    phosphorus INT,
    potassium INT,
    rainfall DECIMAL(12,2),
    humidity DECIMAL(8,2),
    temperature DECIMAL(8,2),
    crop_yield DECIMAL(12,2),
    rainfall_temperature DECIMAL(15,2),
    humidity_temperature DECIMAL(15,2),
    npk_ratio DECIMAL(10,2),
    weather_index DECIMAL(10,2),
    crop VARCHAR(100),
    soil_ph DECIMAL(5,2),
    soil_type VARCHAR(50),
    irrigation_method VARCHAR(100),
    fertilizer_used_kg DECIMAL(12,2),
    pesticide_usage_kg DECIMAL(12,2),
    soil_moisture DECIMAL(8,2),
    sunshine_hours DECIMAL(8,2),
    wind_speed DECIMAL(8,2),
    altitude_m DECIMAL(10,2),
    organic_carbon DECIMAL(8,2),
    soil_texture VARCHAR(50)
);


select count(*) from agriculture_data;


SELECT COUNT(*) AS total_records
FROM agriculture_data;

DESCRIBE agriculture_data;

-- Changed the Column Name SteteName

ALTER TABLE agriculture_data RENAME COLUMN ï»¿StateName TO StateName;

ALTER TABLE agriculture_data RENAME COLUMN `Crop Yield` TO CropYield;

select * from agriculture_data;


select * from agriculture_data limit 10;

SELECT DISTINCT StateName, count(*) TotalStates 
from agriculture_data
group by StateName
order by TotalStates desc;


SELECT DISTINCT crop
FROM agriculture_data;


SELECT DISTINCT crop, count(*) TotalStates 
from agriculture_data
group by crop
order by TotalStates desc;

SELECT StateName, Season, rainfall, Crop Yield, Soil_Moisture, Wind_speed
from agriculture_data;


-- Business question: Which 10 agricultural records have the highest crop yield?

SELECT StateName, Crop, count(CropYield) as Crp
FROM agriculture_data
Where Crop = 'soyabean'
group by StateName
order by Crp desc
Limit 10;

-- Business question: Which 10 agricultural records have the lowerst crop yield?

SELECT StateName, Crop, count(CropYield) Crrp
from agriculture_data
Where crop = 'soyabean'
group by StateName
order by Crrp
LIMIT 10;

-- Question 1: Find the top 10 highest-yielding crops in Kerala.
SELECT StateName, Crop, count(CropYield) KeralaCrop
FROM agriculture_data
Where StateName = 'Kerala'
group by Crop
order by KeralaCrop desc
limit 10;

-- Question 2: Find crops with yield above 5,000 and rainfall above 1,500.
SELECT StateName, Crop, COUNT(Cropyield) CY
FROM agriculture_data
WHERE Cropyield > 5000 AND rainfall > 1500
group by StateName, Crop
order by CY desc
LIMIT 10;


-- Question 3: Find unique crops cultivated in Tamil Nadu.
SELECT DISTINCT Crop, StateName
from agriculture_data
WHERE StateName = 'Kerala';


-- Question 4: Show the 20 records with the lowest crop yield.
SELECT StateName, Crop, COUNT(CropYield) CntCY
FROM agriculture_data
group by StateName, Crop
order by CntCY asc 
Limit 20;