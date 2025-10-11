
-- Stored Procedure: sp_GetProductsSuppliersForCustomerToday(@CustomerID)
-- Returns products and suppliers for orders placed by the customer today
-- =============================================
CREATE PROCEDURE dbo.sp_GetProductsSuppliersForCustomerToday
    @CustomerID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT DISTINCT
        o.OrderID,
        CONVERT(date, o.OrderDate) AS OrderDate,
        p.ProductID, p.ProductName,
        s.SupplierID, s.SupplierName,
        oi.Quantity, oi.UnitPrice
    FROM dbo.Orders o
    INNER JOIN dbo.OrderItems oi ON o.OrderID = oi.OrderID
    INNER JOIN dbo.Products p ON oi.ProductID = p.ProductID
    INNER JOIN dbo.Suppliers s ON p.SupplierID = s.SupplierID
    WHERE o.CustomerID = @CustomerID
      AND CONVERT(date, o.OrderDate) = CONVERT(date, GETDATE());
END;
GO