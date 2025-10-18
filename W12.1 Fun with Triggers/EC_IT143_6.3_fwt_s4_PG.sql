/*****************************************************************************************************************
NAME:    EC_IT143_6.3_Fun_with_Triggers_Step4_pg.sql
PURPOSE: Create an AFTER UPDATE trigger that automatically sets last_modified = GETDATE().

MODIFICATION LOG:
Ver      Date        Author         Description
-----   ----------   -----------    -------------------------------------------------------
1.0     10/14/2025   Peter Gyou  Implemented after-update trigger for automatic timestamp tracking

******************************************************************************************************************/

-- Q1: How can I automatically record the date and time when a customer record is updated?
-- A1: By creating an AFTER UPDATE trigger that sets last_modified = GETDATE() for updated rows.

CREATE OR ALTER TRIGGER trg_UpdateLastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE c
    SET c.last_modified = GETDATE()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.customerid = i.customerid;
END;
GO