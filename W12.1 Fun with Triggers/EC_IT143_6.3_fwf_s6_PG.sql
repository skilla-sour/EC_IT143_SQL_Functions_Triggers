/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Triggers_Step6_pg.sql
PURPOSE: Ask and begin exploring the next question—how to capture who modified a record.

MODIFICATION LOG:
Ver      Date        Author         Description
-----   ----------   -----------    -------------------------------------------------------
1.0     10/14/2025   Peter Gyou  Introduced next question to track the server user who made the update

******************************************************************************************************************/

-- Q2: How can I track *who* modified a record?

-- A2: I can add another column, "last_modified_by", to record the system user who performed the update.
--     SQL Server provides SYSTEM_USER for this purpose.

-- Add the column
ALTER TABLE dbo.t_w3_schools_customers
ADD last_modified_by NVARCHAR(100) NULL;
GO

-- Modify trigger to include username
CREATE OR ALTER TRIGGER trg_UpdateLastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE c
    SET 
        c.last_modified = GETDATE(),
        c.last_modified_by = SYSTEM_USER
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.customerid = i.customerid;
END;
GO

-- Test the trigger
UPDATE dbo.t_w3_schools_customers
SET ContactName = 'Trigger User Test'
WHERE customerid = 2;

SELECT customerid, ContactName, last_modified, last_modified_by
FROM dbo.t_w3_schools_customers
WHERE customerid = 2;