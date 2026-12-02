![Global Workforce Layoffs Cover](./Global%20Workforce%20Layoffs%20SQL%20Infographic.png)
# Global Workforce Layoffs and Industry Trends Analysis

## SWYNEX Technologies – Junior Data Analyst Internship

**Task 1:** Data Cleaning and Preparation  
**Tool:** Microsoft SQL Server (SSMS)  
**Dataset:** Global Company Layoffs (2020–2023)  
**Status:** Completed  

---

## 1. Project Overview

This project focuses on cleaning and preparing a global workforce layoffs dataset for subsequent exploratory data analysis and visualization.

The dataset contains information about companies that reported employee layoffs across different industries, countries, locations and funding stages between 2020 and 2023.

Using Microsoft SQL Server, I transformed the raw dataset into a structured, standardized and analysis-ready dataset while preserving the integrity of the original data.

## 2. Project Objectives

- Identify and remove duplicate records.
- Identify and appropriately handle missing values.
- Standardize inconsistent categorical values.
- Correct inappropriate data types.
- Improve data consistency and reliability.
- Perform final data quality validation.
- Prepare the dataset for future analysis and visualization using SQL, Excel and Power BI.

## 3. Dataset Source

- Original data provider: [Layoffs.fyi](https://layoffs.fyi/)
- Historical dataset: [Alex The Analyst – Global Layoffs Dataset](https://github.com/AlexTheAnalyst/MySQL-YouTube-Series/blob/main/layoffs.csv)
- Original records: 2,361
- Number of columns: 9
- File format: CSV
- Period covered: 2020–2023

The dataset was used for educational and data analytics purposes.

## 4. Tools and Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL
- Microsoft Excel – exported data verification
- GitHub – project documentation and version control

## 5. Data Dictionary

| Column | Description | Final Data Type |
|---|---|---|
| company | Name of the company reporting layoffs | NVARCHAR |
| location | Location associated with the layoff event | NVARCHAR |
| industry | Industry in which the company operates | NVARCHAR |
| total_laid_off | Reported number of employees laid off | INT |
| percentage_laid_off | Proportion of employees laid off | DECIMAL(10,4) |
| date | Date of the reported layoff event | DATE |
| stage | Company funding or development stage | NVARCHAR |
| country | Country associated with the layoff event | NVARCHAR |
| funds_raised_millions | Reported funding raised in millions of dollars | DECIMAL(18,5) |

## 6. Data Cleaning Methodology

### 6.1 Data Importation and Staging

- Created a database named GlobalLayoffs.
- Imported the original CSV dataset into SQL Server.
- Created a staging table to perform data cleaning without modifying the original raw dataset.
- Conducted initial data profiling to understand the dataset structure.

### 6.2 Duplicate Identification and Removal

- Used Common Table Expressions (CTEs) and the ROW_NUMBER() window function.
- Partitioned records using all nine columns to identify exact duplicates.
- Identified and removed five duplicate records.
- Verified that no exact duplicates remained after cleaning.

### 6.3 Data Standardization

- Removed unnecessary spaces from company and location names using TRIM().
- Standardized Crypto, Crypto Currency and CryptoCurrency into a single Crypto category.
- Corrected inconsistent country names by removing the trailing full stop from United States.
- Standardized unknown funding stages and textual NULL values.

### 6.4 Missing Values Treatment

- Converted textual NULL values into actual SQL NULL values.
- Investigated missing industry information using existing company records.
- Populated missing industry values for Airbnb, Carvana and Juul using information available within the dataset.
- Retained missing values where reliable replacement information was unavailable.
- Removed 361 records where both total_laid_off and percentage_laid_off were NULL because they provided no quantitative information on the magnitude or severity of layoffs.

### 6.5 Data Type Conversion

- Used TRY_CAST() to validate numerical values before conversion.
- Used TRY_CONVERT() with date style 101 to validate dates in MM/DD/YYYY format.
- Converted total_laid_off from NVARCHAR to INT.
- Converted percentage_laid_off to DECIMAL(10,4).
- Converted the date column from NVARCHAR to DATE.
- Converted funds_raised_millions to DECIMAL(18,5).

### 6.6 Final Data Quality Validation

- Verified the final data types of all nine columns.
- Rechecked the cleaned dataset for exact duplicates.
- Assessed the remaining missing values in every column.
- Compared the original and cleaned record counts.
- Exported the cleaned dataset in CSV format.
- Verified the exported column headers and record count.

## 7. Data Cleaning Results

| Metric | Result |
|---|---:|
| Original records | 2,361 |
| Duplicate records removed | 5 |
| Records removed with both layoff measures missing | 361 |
| Total records removed | 366 |
| Final cleaned records | 1,995 |
| Data retention rate | 84.50% |
| Data reduction rate | 15.50% |
| Remaining exact duplicate records | 0 |
| Final number of columns | 9 |

## 8. Remaining Missing Values

| Column | Missing Values |
|---|---:|
| company | 0 |
| location | 0 |
| industry | 1 |
| total_laid_off | 378 |
| percentage_laid_off | 423 |
| date | 1 |
| stage | 320 |
| country | 0 |
| funds_raised_millions | 165 |
| Total | 1,288 |

Missing values were intentionally retained where accurate replacement information was unavailable. This approach prevents the introduction of inaccurate or misleading data.

The total represents missing individual values rather than the number of incomplete records.

## 9. SQL Concepts and Functions Applied

- CREATE DATABASE
- SELECT INTO
- INSERT INTO
- SELECT DISTINCT
- UPDATE
- DELETE
- ALTER TABLE
- Common Table Expressions (CTEs)
- ROW_NUMBER()
- PARTITION BY
- ORDER BY
- TRIM()
- CASE WHEN
- TRY_CAST()
- TRY_CONVERT()
- COUNT()
- LIKE
- IN
- IS NULL
- IS NOT NULL
- INFORMATION_SCHEMA.COLUMNS

## 10. Key Skills Demonstrated

- SQL database management
- Data profiling
- Data cleaning and preparation
- Duplicate identification and removal
- Missing values management
- Data standardization
- Data type conversion
- Data quality assessment
- Analytical problem-solving
- Technical documentation

## 11. Dataset Limitations

- Some layoff figures, funding amounts and funding stages remain unknown.
- Records without both quantitative layoff measures were excluded from the cleaned dataset.
- The record with a missing date cannot be included in date-based trend analysis.
- Total reported layoffs may underestimate actual layoffs because some numerical information is unavailable.
- Missing SQL values are represented as NULL text in the exported CSV and should be interpreted as missing information during import.
- The historical dataset covers 2020–2023 and does not represent current global workforce trends.

## 12. Future Analysis

The cleaned dataset provides a foundation for subsequent analysis, including:

- Global layoff trends over time.
- Industries most affected by workforce layoffs.
- Countries with the highest reported employee layoffs.
- Companies reporting the largest workforce reductions.
- Layoff patterns across company funding stages.
- Relationships between company funding and reported layoffs.
- Interactive dashboards using Power BI and Excel.

## 13. Project Conclusion

Through this project, I gained practical experience in transforming raw data into a structured and reliable dataset using Microsoft SQL Server.

The cleaning process reduced the dataset from 2,361 to 1,995 records while addressing duplicate records, inconsistent values, inappropriate data types and missing information.

This project strengthened my understanding of data quality, SQL-based data preparation and the importance of informed data cleaning decisions in the data analytics lifecycle.

## 14. Acknowledgements

- SWYNEX Technologies – Internship opportunity and practical learning experience.
- Layoffs.fyi – Original data provider.
- Alex The Analyst – Historical dataset and SQL learning reference.

## Author

**Joan Wangui Chege**

Junior Data Analyst Intern | SWYNEX Technologies

---

*This project was developed as part of Task 1 of the SWYNEX Technologies Data Analyst Internship.*
