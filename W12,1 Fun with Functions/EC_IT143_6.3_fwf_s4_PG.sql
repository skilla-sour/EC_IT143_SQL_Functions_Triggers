/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Functions_Step4_PG.SQL
PURPOSE: Research and test a method for extracting the first name from ContactName.

MODIFICATION LOG:
Ver      Date        Author          Description
-----   ----------   -----------     -------------------------------------------------------------------------------
1.0     10/14/2025   Peter Gyou   Step 4: researched and verified string extraction logic

RUNTIME: <1s

NOTES:
This step documents the process of researching solutions and validating the ad hoc query. 
CHARINDEX and LEFT functions are confirmed to work for splitting the first name from ContactName.
******************************************************************************************************************/

-- Q1: How can I extract the first name from ContactName?
-- A1: Research shows that using CHARINDEX() to find the space position 
--     and LEFT() to capture the substring before it is effective.

-- Testing query based on research:
SELECT 
    ContactName,
    CHARINDEX(' ', ContactName + ' ') AS SpacePosition,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS FirstName
FROM dbo.t_w3_schools_customers;

-- ? Research References:
-- 1. Microsoft Docs - CHARINDEX (Transact-SQL): https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
-- 2. Microsoft Docs - LEFT (Transact-SQL): https://learn.microsoft.com/en-us/sql/t-sql/functions/left-transact-sql
-- 3. Stack Overflow: "How to split first name and last name in SQL Server" 
--    https://stackoverflow.com/questions/10682664/split-first-name-and-last-name-in-sql-server