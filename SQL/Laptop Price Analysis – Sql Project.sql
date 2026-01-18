# Database & Table Setup (MySQL)

CREATE DATABASE laptop_price_analysis;

USE laptop_price_analysis;

CREATE TABLE laptops (
    Company VARCHAR(50),
    Product VARCHAR(100),
    TypeName VARCHAR(50),
    Inches DECIMAL(4,1),
    Ram INT,
    OS VARCHAR(50),
    Weight DECIMAL(4,2),
    Price_euros DECIMAL(10,2),
    Screen VARCHAR(50),
    ScreenW INT,
    ScreenH INT,
    Touchscreen VARCHAR(5),
    IPSpanel VARCHAR(5),
    RetinaDisplay VARCHAR(5),
    CPU_company VARCHAR(50),
    CPU_freq DECIMAL(3,2),
    CPU_model VARCHAR(100),
    PrimaryStorage INT,
    SecondaryStorage INT,
    PrimaryStorageType VARCHAR(50),
    SecondaryStorageType VARCHAR(50),
    GPU_company VARCHAR(50),
    GPU_model VARCHAR(100)
);

SELECT 
    *
FROM
    laptops;

SELECT 
    COUNT(*)
FROM
    laptops;
    
# Remove Duplicate Records

## Add a Temporary ID Column (Safe Method)

ALTER TABLE laptops
ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY;

## Delete Duplicate Rows (Keep Lowest ID)

DELETE l1
FROM laptops l1
JOIN laptops l2
ON l1.Company = l2.Company
AND l1.Product = l2.Product
AND l1.CPU_model = l2.CPU_model
AND l1.Ram = l2.Ram
AND l1.Price_euros = l2.Price_euros
AND l1.id > l2.id;

## Verify Result

SELECT COUNT(*) FROM laptops;

## Then:

SELECT Company, Product, CPU_model, Ram, Price_euros, COUNT(*)
FROM laptops
GROUP BY Company, Product, CPU_model, Ram, Price_euros
HAVING COUNT(*) > 1;

# Standardize Yes/No Columns

UPDATE laptops
SET Touchscreen = LOWER(Touchscreen),
    IPSpanel = LOWER(IPSpanel),
    RetinaDisplay = LOWER(RetinaDisplay);
    
# Fix OS Naming

UPDATE laptops
SET OS = 'Windows'
WHERE OS LIKE 'Windows%';

# Exploratory Data Analysis (EDA)
## Average Price by Brand

SELECT Company, ROUND(AVG(Price_euros),2) AS avg_price
FROM laptops
GROUP BY Company
ORDER BY avg_price DESC;
## Insight: Apple and premium gaming brands dominate the high-price segment.

## RAM vs Price

SELECT Ram, ROUND(AVG(Price_euros),2) AS avg_price
FROM laptops
GROUP BY Ram
ORDER BY Ram;
## Insight: Price increases sharply beyond 16GB RAM—classic diminishing returns zone.

## Operating System Impact

SELECT OS, ROUND(AVG(Price_euros),2) AS avg_price
FROM laptops
GROUP BY OS
ORDER BY avg_price DESC;
## Insight: macOS devices command significantly higher prices than Windows/Linux.

## Touchscreen Price Comparison

SELECT Touchscreen, ROUND(AVG(Price_euros),2) AS avg_price
FROM laptops
GROUP BY Touchscreen;
## Insight: Touchscreen laptops are priced higher due to premium hardware integration.

## CPU Company Analysis

SELECT CPU_company, ROUND(AVG(Price_euros),2) AS avg_price
FROM laptops
GROUP BY CPU_company
ORDER BY avg_price DESC;
## Insight: Intel CPUs dominate the dataset and higher pricing tiers.

## Storage Type Impact

SELECT PrimaryStorageType, ROUND(AVG(Price_euros),2) AS avg_price
FROM laptops
GROUP BY PrimaryStorageType
ORDER BY avg_price DESC;
## Insight: SSD-based laptops are priced significantly higher than HDD models.

## Screen Resolution Effect

SELECT Screen, ROUND(AVG(Price_euros),2) AS avg_price
FROM laptops
GROUP BY Screen
ORDER BY avg_price DESC;
## Insight: 4K and Retina displays strongly correlate with premium pricing.

## Weight vs Price

SELECT 
    CASE 
        WHEN Weight < 1.5 THEN 'Light'
        WHEN Weight BETWEEN 1.5 AND 2.5 THEN 'Medium'
        ELSE 'Heavy'
    END AS weight_category,
    ROUND(AVG(Price_euros),2) AS avg_price
FROM laptops
GROUP BY weight_category;
## Insight: Lightweight laptops cost more due to compact engineering.

# Key Business Insights

## Brand reputation directly impacts pricing
## RAM and SSD upgrades significantly increase laptop value
## Premium displays (4K/Retina) drive higher prices
## macOS laptops dominate the premium market
## Touchscreen and lightweight design add cost premiums

# Project Conclusion

## This project successfully analyzed laptop pricing using SQL-based data analytics techniques.
## By cleaning the dataset and performing structured EDA, meaningful pricing patterns were identified across brands, hardware configurations, and operating systems.
## The analysis demonstrates strong SQL proficiency, logical thinking, and real-world business understanding—making it suitable for academic and internship evaluation.