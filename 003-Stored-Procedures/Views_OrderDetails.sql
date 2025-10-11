
-- VIEW: vw_OrderDetails
-- Provides order line details plus computed order total, supplier, review rating
-- =============================================
CREATE VIEW dbo.vw_OrderDetails
AS
SELECT
    o.OrderID,
    o.OrderDate,
    o.CustomerID,
    c.FullName AS CustomerName,
    p.ProductID,
    p.ProductName,
    p.Category,
    s.SupplierID,
    s.SupplierName,
    oi.Quantity,
    oi.UnitPrice,
    oi.LineTotal,

    -- OrderTotal computed using window func per order
    SUM(oi.Quantity * oi.UnitPrice) OVER (PARTITION BY o.OrderID) AS OrderTotal,
    r.Rating AS ReviewRating,
    o.Status
FROM dbo.Orders o
JOIN dbo.Customers c ON o.CustomerID = c.CustomerID
JOIN dbo.OrderItems oi ON o.OrderID = oi.OrderID
JOIN dbo.Products p ON oi.ProductID = p.ProductID
JOIN dbo.Suppliers s ON p.SupplierID = s.SupplierID
LEFT JOIN dbo.Reviews r ON r.OrderID = o.OrderID AND r.ProductID = p.ProductID;
GO