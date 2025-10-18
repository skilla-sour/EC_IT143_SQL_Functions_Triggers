/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Functions_Step5_PG.SQL
PURPOSE: Create a scalar function that returns the first name from ContactName.

MODIFICATION LOG:
Ver      Date        Author          Description
-----   ----------   -----------     -------------------------------------------------------------------------------
1.0     10/14/2025   Peter Gyou   Step 5: created dbo.fn_GetFirstName function

RUNTIME: <1s

NOTES: 
Converts ad hoc query logic into a reusable scalar function.
******************************************************************************************************************/

-- Q1: How can I extract the first name from ContactName?
-- A1: By using LEFT() and CHARINDEX() in a scalar function.

CREATE FUNCTION dbo.fn_GetFirstName (@FullName NVARCHAR(100))
RETURNS NVARCHAR(50)
AS
BEGIN
    RETURN LEFT(@FullName, CHARINDEX(' ', @FullName + ' ') - 1);
END
GO

-- Test the function
SELECT 
    ContactName, 
    dbo.fn_GetFirstName(ContactName) AS FirstName
FROM dbo.t_w3_schools_customers;