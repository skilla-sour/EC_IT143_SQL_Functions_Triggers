/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Triggers_Step5_pg.sql
PURPOSE: Test the AFTER UPDATE trigger to confirm that the last_modified column is updated.

MODIFICATION LOG:
Ver      Date        Author         Description
-----   ----------   -----------    -------------------------------------------------------
1.0     10/13/2025   Peter Gyou  Tested trigger for correct timestamp update after record modification

******************************************************************************************************************/

-- Q1: Does the trigger update the last_modified column as expected?
-- A1: Let's test by updating a record.

-- Before update
SELECT customerid, ContactName, last_modified
FROM dbo.t_w3_schools_customers
WHERE customerid = 1;

-- Update
UPDATE dbo.t_w3_schools_customers
SET ContactName = 'Updated Contact Test'
WHERE customerid = 1;

-- After update
SELECT customerid, ContactName, last_modified
FROM dbo.t_w3_schools_customers
WHERE customerid = 1;

-- Expectation:
-- The last_modified column should now contain the current timestamp.