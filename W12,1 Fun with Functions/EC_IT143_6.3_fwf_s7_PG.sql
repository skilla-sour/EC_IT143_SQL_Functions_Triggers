/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Functions_Step7_PG.SQL
PURPOSE: Validate function behavior with no matching or null ContactName values.

MODIFICATION LOG:
Ver      Date        Author          Description
-----   ----------   -----------     -------------------------------------------------------
1.0     10/14/2025  Peter Gyou  Step 7: confirmed function handles NULL or empty strings

RUNTIME: <1 s
******************************************************************************************************************/

-- Test case: null or blank ContactName
DECLARE @test1 NVARCHAR(100) = NULL;
DECLARE @test2 NVARCHAR(100) = '';
DECLARE @test3 NVARCHAR(100) = 'SingleName';

SELECT
    @test1 AS InputValue,
    dbo.fn_GetFirstName(@test1) AS FunctionOutput
UNION ALL
SELECT
    @test2,
    dbo.fn_GetFirstName(@test2)
UNION ALL
SELECT
    @test3,
    dbo.fn_GetFirstName(@test3);

-- ✅ Expectation:
-- NULL → NULL
-- '' → ''
-- 'SingleName' → 'SingleName' (no space found)