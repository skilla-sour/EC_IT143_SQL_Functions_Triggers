/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Functions_Step6_PG.SQL
PURPOSE: Compare the results from the ad hoc query to the new scalar function results.

MODIFICATION LOG:
Ver      Date        Author          Description
-----   ----------   -----------     -------------------------------------------------------
1.0     10/13/2025   Peter Gyou   Step 6: validated function output versus ad hoc query

RUNTIME: <1 s
******************************************************************************************************************/

-- Compare both methods side-by-side
SELECT 
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS AdHoc_FirstName,
    dbo.fn_GetFirstName(ContactName)                         AS Function_FirstName
FROM dbo.t_w3_schools_customers;

-- ? Verification:
-- The AdHoc_FirstName and Function_FirstName columns should be identical for all rows.