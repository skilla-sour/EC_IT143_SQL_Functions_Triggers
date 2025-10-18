/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Triggers_Step3_pg.sql
PURPOSE: Research and test a simple AFTER UPDATE trigger that updates a "last_modified" column.

MODIFICATION LOG:
Ver      Date        Author         Description
-----   ----------   -----------    -------------------------------------------------------
1.0     10/14/2025   Peter Gyou  Tested trigger structure and syntax using Microsoft documentation and Stack Overflow references

******************************************************************************************************************/

-- References:
-- https://stackoverflow.com/questions/43002268/after-update-trigger-to-update-a-column
-- https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql

-- Ensure table has the "last_modified" column
ALTER TABLE dbo.t_w3_schools_customers
ADD last_modified DATETIME NULL;
GO

-- Test insert
SELECT TOP 5 * FROM dbo.t_w3_schools_customers;