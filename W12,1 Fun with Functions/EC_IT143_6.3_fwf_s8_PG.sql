/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Functions_Step8_PG.SQL
PURPOSE: Develop next question and begin process for extracting the last name.

MODIFICATION LOG:
Ver      Date        Author          Description
-----   ----------   -----------     -------------------------------------------------------
1.0     10/14/2025  Peter Gyou   Step 8: introduced new question for last-name extraction

RUNTIME: <1 s
******************************************************************************************************************/

-- Q2: How can I extract the LAST name from ContactName?

SELECT 
    ContactName,
    RIGHT(ContactName, LEN(ContactName) - CHARINDEX(' ', ContactName + ' ')) AS LastNameGuess
FROM dbo.t_w3_schools_customers;

