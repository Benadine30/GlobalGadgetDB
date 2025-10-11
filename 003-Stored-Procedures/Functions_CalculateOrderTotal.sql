
-- UDF: fn_CalculateOrderTotal(@OrderID)
-- Returns order total (decimal) for a single order
-- =============================================
CREATE FUNCTION dbo.fn_CalculateOrderTotal(@OrderID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @total DECIMAL(12,2);

    SELECT @total = COALESCE(SUM(Quantity * UnitPrice), 0.00)
    FROM dbo.OrderItems
    WHERE OrderID = @OrderID;

    RETURN @total;
END;
GO