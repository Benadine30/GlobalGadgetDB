
-- Stored Procedure: sp_UpdateSupplier(@SupplierID,...)
-- Safe update: uses COALESCE to allow partial updates
-- =============================================
CREATE PROCEDURE dbo.sp_UpdateSupplier
    @SupplierID INT,
    @SupplierName NVARCHAR(150) = NULL,
    @ContactName NVARCHAR(100) = NULL,
    @Phone NVARCHAR(30) = NULL,
    @Email NVARCHAR(150) = NULL,
    @Address NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Suppliers
    SET
        SupplierName = COALESCE(@SupplierName, SupplierName),
        ContactName  = COALESCE(@ContactName, ContactName),
        Phone        = COALESCE(@Phone, Phone),
        Email        = COALESCE(@Email, Email),
        Address      = COALESCE(@Address, Address)
        WHERE SupplierID = @SupplierID;

    SELECT * FROM dbo.Suppliers WHERE SupplierID = @SupplierID;
END;
GO