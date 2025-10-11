
-- Stored Procedure: sp_SearchProducts
-- Search products by name fragment; returns recent orders first
-- =============================================
CREATE PROCEDURE dbo.sp_SearchProducts
    @searchTerm NVARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        p.ProductID, p.ProductName, p.Category, p.Price,
        s.SupplierName,
        o.OrderID, o.OrderDate, o.Status,
        oi.Quantity, oi.UnitPrice
    FROM dbo.Products p
    LEFT JOIN dbo.Suppliers s ON p.SupplierID = s.SupplierID
    LEFT JOIN dbo.OrderItems oi ON p.ProductID = oi.ProductID
    LEFT JOIN dbo.Orders o ON oi.OrderID = o.OrderID
    WHERE p.ProductName LIKE '%' + @searchTerm + '%'
    ORDER BY o.OrderDate DESC;  -- most recent orders first (NULLs appear last)
    END;
GO