/*
==================================================
SWYNEX Technologies - Data Analytics Internship
Task 1: Data Cleaning and Preparation

Project: Global Workforce Layoffs Analysis
Tool: Microsoft SQL Server (SSMS)
Data Source: Layoffs.fyi

Objective:
To clean, standardize and validate raw global
layoffs data for subsequent analysis and visualization.
==================================================
*/

CREATE DATABASE GlobalLayoffs;

USE GlobalLayoffs;

SELECT *
FROM dbo.layoffsRaw;

SELECT COUNT (*) AS TotalRecords
FROM dbo.layoffsRaw;

-- Inspecting column names, data types and character lengths

SELECT COLUMN_NAME,
       DATA_TYPE,
       CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'layoffsRaw'
AND TABLE_SCHEMA = 'dbo'
ORDER BY ORDINAL_POSITION;

SELECT *
INTO dbo.layoffsRawStaging
FROM dbo.layoffsRaw;

EXEC sp_rename 'dbo.LayoffsRawStaging', 'LayoffsStaging';

SELECT *
FROM dbo.LayoffsStaging;

-- IDENTIFYING DUPLICATE RECORDS

WITH DuplicateRecords AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY company, [location], industry,
            total_laid_off, percentage_laid_off,
            [date], stage, country, funds_raised_millions
            ORDER BY company
        ) AS RowNum
    FROM dbo.LayoffsStaging
)
SELECT *
FROM DuplicateRecords
WHERE RowNum > 1;

--REMOVING DUPLICATES

WITH DuplicateRecords AS (
SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY company, [location], industry,
            total_laid_off, percentage_laid_off,
            [date], stage, country, funds_raised_millions
            ORDER BY company
        ) AS RowNum
    FROM dbo.LayoffsStaging)
DELETE
FROM DuplicateRecords
WHERE RowNum > 1; 
    
--VERIFYING DUPLICATES REMOVAL

WITH DuplicateRecords AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY company, [location], industry,
            total_laid_off, percentage_laid_off,
            [date], stage, country, funds_raised_millions
            ORDER BY company
        ) AS RowNum
    FROM dbo.LayoffsStaging
)
SELECT *
FROM DuplicateRecords
WHERE RowNum > 1;


--DATA STANDARDIZATION
SELECT DISTINCT company
FROM dbo.LayoffsStaging;

SELECT company, TRIM(company) AS TrimmedCompany
FROM dbo.LayoffsStaging;

UPDATE dbo.LayoffsStaging
SET company = TRIM(company);

SELECT DISTINCT location
FROM dbo.LayoffsStaging;

SELECT [location], TRIM([location]) AS Trimmedlocation
FROM dbo.LayoffsStaging;

UPDATE dbo.LayoffsStaging
SET [location] = TRIM([location]);

SELECT DISTINCT industry 
FROM dbo.LayoffsStaging
ORDER BY industry;

SELECT *
FROM dbo.LayoffsStaging
WHERE industry LIKE 'Crypto%';

-- Standardize inconsistent cryptocurrency industry names

UPDATE dbo.LayoffsStaging
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

UPDATE dbo.LayoffsStaging
SET industry = NULL
WHERE industry = 'NULL';

SELECT *
FROM dbo.LayoffsStaging
WHERE industry IS NULL;

SELECT *
FROM dbo.LayoffsStaging
WHERE company IN ('Airbnb', 'Bally''s Interactive', 'Juul', 'Carvana')
ORDER BY company;

UPDATE dbo.LayoffsStaging
SET industry = CASE
    WHEN company = 'Airbnb' THEN 'Travel'
    WHEN company = 'Carvana' THEN 'Transportation'
    WHEN company = 'Juul' THEN 'Consumer'
    ELSE industry
END
WHERE industry IS NULL
AND company IN ('Airbnb', 'Carvana', 'Juul');

SELECT *
FROM dbo.LayoffsStaging
WHERE industry IS NULL;

-- I populated three missing industry values using existing
-- company information within the dataset.
-- I retained the NULL value for Bally's Interactive because
-- no corresponding industry information was available.

SELECT DISTINCT total_laid_off
FROM dbo.LayoffsStaging
ORDER BY total_laid_off;

SELECT *
FROM dbo.LayoffsStaging
WHERE total_laid_off = 'NULL';

UPDATE dbo.LayoffsStaging
SET total_laid_off = NULL
WHERE total_laid_off = 'NULL';

SELECT *
FROM dbo.LayoffsStaging
WHERE total_laid_off IS NULL;

-- I retained the NULL values in the total_laid_off column
-- because the actual number of employees laid off is unknown.
-- Replacing these values with zero or estimated figures
-- would compromise the accuracy of the analysis.

SELECT total_laid_off
FROM dbo.LayoffsStaging
WHERE TRY_CAST(total_laid_off AS INT) IS NULL
AND total_laid_off IS NOT NULL;

ALTER TABLE dbo.LayoffsStaging
ALTER COLUMN total_laid_off INT NULL;

-- Inspecting the percentage_laid_off column for missing
-- values, inconsistent entries and invalid percentages
SELECT DISTINCT percentage_laid_off
FROM dbo.LayoffsStaging
ORDER BY percentage_laid_off;

SELECT *
FROM dbo.LayoffsStaging
WHERE percentage_laid_off = 'NULL';

-- I converted NULL values stored as text into actual SQL NULLs
-- to ensure consistency in the percentage_laid_off column.
UPDATE dbo.LayoffsStaging
SET percentage_laid_off = NULL
WHERE percentage_laid_off = 'NULL';

SELECT *
FROM dbo.LayoffsStaging
WHERE percentage_laid_off IS NULL;

--CHANGING THE DATA TYPE FOR THE percentage_laid_off COLUMN
SELECT percentage_laid_off
FROM dbo.LayoffsStaging
WHERE TRY_CAST (percentage_laid_off AS DECIMAL (10,4)) IS NULL
AND percentage_laid_off IS NOT NULL;

ALTER TABLE dbo.LayoffsStaging
ALTER COLUMN percentage_laid_off DECIMAL(10,4) NULL;


SELECT *
FROM dbo.LayoffsStaging
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT COUNT(*) AS MissingLayoffRecords
FROM dbo.LayoffsStaging
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

DELETE FROM dbo.LayoffsStaging
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

-- I removed records where both total_laid_off and
-- percentage_laid_off were NULL because they contained
-- no quantitative information on the magnitude or
-- severity of the reported layoffs.
-- I preserved these records in the original raw dataset

SELECT DISTINCT date 
FROM dbo.LayoffsStaging
ORDER BY date;

SELECT *
FROM dbo.LayoffsStaging
WHERE date = 'NULL';

UPDATE dbo.LayoffsStaging
SET date = NULL
WHERE date = 'NULL';

SELECT *
FROM dbo.LayoffsStaging
WHERE date IS NULL;

SELECT [date]
FROM dbo.LayoffsStaging
WHERE TRY_CONVERT(DATE, [date], 101) IS NULL
AND [date] IS NOT NULL;

SET DATEFORMAT mdy;

ALTER TABLE dbo.LayoffsStaging
ALTER COLUMN [date] DATE NULL;

SELECT DISTINCT stage
FROM dbo.LayoffsStaging
ORDER BY stage;

SELECT * 
FROM dbo.LayoffsStaging
WHERE stage = 'NULL';

SELECT * 
FROM dbo.LayoffsStaging
WHERE stage = 'Unknown';

UPDATE dbo.LayoffsStaging
SET stage = NULL
WHERE stage IN ('Unknown', 'NULL');

SELECT * 
FROM dbo.LayoffsStaging
WHERE stage IS NULL;
-- I standardized 'Unknown' and text 'NULL' values
-- to actual SQL NULL values to ensure consistency
-- in the stage column and simplify subsequent analysis.

SELECT DISTINCT country
FROM dbo.LayoffsStaging
ORDER BY country;

-- Standardizing country names by removing unnecessary
-- punctuation to ensure consistency.
UPDATE dbo.LayoffsStaging
SET country = 'United States'
WHERE country LIKE 'United States.'

SELECT DISTINCT country
FROM dbo.LayoffsStaging
ORDER BY country;

SELECT DISTINCT funds_raised_millions
FROM dbo.LayoffsStaging
ORDER BY funds_raised_millions;

SELECT *
FROM dbo.LayoffsStaging
WHERE funds_raised_millions = 'NULL';

UPDATE dbo.LayoffsStaging
SET funds_raised_millions = NULL
WHERE funds_raised_millions = 'NULL';

SELECT *
FROM dbo.LayoffsStaging
WHERE funds_raised_millions IS NULL;

-- I am converting the funding column to DECIMAL
-- to enable accurate numerical analysis while
-- preserving missing values.

ALTER TABLE dbo.LayoffsStaging
ALTER COLUMN funds_raised_millions DECIMAL(18,5) NULL;
SELECT funds_raised_millions
FROM dbo.LayoffsStaging
WHERE TRY_CAST(funds_raised_millions AS DECIMAL(18,5)) IS NULL
AND funds_raised_millions IS NOT NULL;

ALTER TABLE dbo.LayoffsStaging
ALTER COLUMN funds_raised_millions DECIMAL(18,5) NULL;


-- verifying the final data types to ensure
-- that all columns are appropriately structured
-- for subsequent analysis and visualization.

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'LayoffsStaging'
AND TABLE_SCHEMA = 'dbo';

-- I am rechecking for duplicate records to ensure
-- that the standardization and cleaning processes
-- have not introduced additional duplicates.
WITH DuplicateRecords AS (
    SELECT *,
    ROW_NUMBER() OVER (
        PARTITION BY company, location, industry,
        total_laid_off, percentage_laid_off,
        [date], stage, country, funds_raised_millions
        ORDER BY company
    ) AS RowNum
    FROM dbo.LayoffsStaging
)
SELECT *
FROM DuplicateRecords
WHERE RowNum > 1;

-- I am comparing the original and final record counts
-- to determine the total number of records removed
-- during the data cleaning process
SELECT COUNT(*) AS OriginalRecordCount
FROM dbo.layoffsRaw;

SELECT COUNT(*) AS CleanedRecordCount
FROM dbo.LayoffsStaging;

SELECT *
FROM dbo.LayoffsStaging;