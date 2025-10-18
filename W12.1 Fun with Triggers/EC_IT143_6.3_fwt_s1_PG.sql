/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Triggers_Step1_PG.SQL
PURPOSE: Begin the process of exploring triggers by asking a focused question.

MODIFICATION LOG:
Ver      Date        Author         Description
-----   ----------   -----------    -------------------------------------------------------
1.0     10/14/2025  Peter Gyou  Initial step – pose the first trigger question

******************************************************************************************************************/

-- Q1: How can I automatically record the date and time when a customer record is updated?

-- A1: I want SQL Server to automatically update a "last_modified" field whenever someone updates a record
-- in the t_w3_schools_customers table.