/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Triggers_Step2_PG.SQL
PURPOSE: Begin constructing an answer to the first trigger question.

MODIFICATION LOG:
Ver      Date        Author         Description
-----   ----------   -----------    -------------------------------------------------------
1.0     10/14/2025   Peter Gyou  Outlined next steps toward implementing an AFTER UPDATE trigger

******************************************************************************************************************/

-- Q1: How can I automatically record the date and time when a customer record is updated?

-- A1: I could create an AFTER UPDATE trigger on the t_w3_schools_customers table.
--     The trigger should capture the current date/time using GETDATE() and store it in a "last_modified" column.

-- Next logical step:
-- 1. Verify that the table has a "last_modified" column.
-- 2. If not, add one using ALTER TABLE.
-- 3. Write the trigger code that fires after UPDATE to populate that column.