
-- =============================================
-- Stored Procedure: sp_ShipOrder(@OrderID)
-- Safely ships an order:
-- 1) ensures status transition is allowed
-- 2) locks relevant inventory rows with UPDLOCK,HOLDLOCK
-- 3) checks stock availability
-- 4) updates Orders.Status -> 'shipped' (triggers will handle decrement)
-- This design ensures atomic behaviour and avoids race conditions.
-- =============================================
CREATE PROCEDURE dbo.sp_ShipOrder
    @OrderID INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRAN;

    -- ensure order exists and is not already shipped or cancelled/delivered
    DECLARE @currentStatus NVARCHAR(20);
    SELECT @currentStatus = Status FROM dbo.Orders WHERE OrderID = @OrderID;

    IF @currentStatus IS NULL
    BEGIN
        ROLLBACK;
        THROW 51010, 'Order not found', 1;
    END

    IF LOWER(@currentStatus) IN ('shipped','delivered','cancelled')
    BEGIN
        ROLLBACK;
        THROW 51011, 'Order not in a shippable state', 1;
    END

    -- Lock inventory rows for products in this order to prevent concurrent modifications
    -- Note: we use UPDLOCK & HOLDLOCK to take an update lock and hold till commit
    ;WITH OrderProducts AS (
        SELECT oi.ProductID, oi.Quantity
        FROM dbo.OrderItems oi
        WHERE oi.OrderID = @OrderID
    )
    SELECT inv.ProductID, inv.QuantityOnHand
    FROM dbo.Inventory inv WITH (UPDLOCK, HOLDLOCK)
    INNER JOIN OrderProducts op ON inv.ProductID = op.ProductID;

    -- Now check availability
    IF EXISTS (
        SELECT 1
        FROM dbo.Inventory inv
        INNER JOIN dbo.OrderItems oi ON inv.ProductID = oi.ProductID
        WHERE oi.OrderID = @OrderID AND inv.QuantityOnHand < oi.Quantity
    )
    BEGIN
        ROLLBACK;
        THROW 51012, 'Insufficient stock to ship the order', 1;
    END

    -- All good; update order status to shipped (trigger will decrement stock)
    UPDATE dbo.Orders
    SET Status = 'shipped', ShippedDate = SYSUTCDATETIME()
    WHERE OrderID = @OrderID;

    COMMIT;
END;
GO
