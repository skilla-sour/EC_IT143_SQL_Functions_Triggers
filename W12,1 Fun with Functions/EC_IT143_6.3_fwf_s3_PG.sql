/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Functions_Step3_PG.SQL
PURPOSE: Build and test an ad hoc SQL query that extracts first names.

MODIFICATION LOG:
Ver      Date        Author          Description
-----   ----------   -----------     -------------------------------------------------------------------------------
1.0     10/14/2025  Peter Gyou  Step 3: created ad hoc test query

RUNTIME: <1s

NOTES: 
Temporary query for verifying string extraction logic before converting to a function.
******************************************************************************************************************/

-- Q1: How can I extract the first name from ContactName?
-- A1: Use CHARINDEX to find the first space and LEFT() to extract the substring.

SELECT 
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS FirstName
FROM dbo.t_w3_schools_customers;