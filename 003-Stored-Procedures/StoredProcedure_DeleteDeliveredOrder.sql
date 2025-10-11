
-- Stored Procedure: sp_DeleteDeliveredOrder(@OrderID)
-- Deletes order only if Status = 'delivered' (safeguard)
-- This procedure also deletes related reviews and orderitems (cascade/explicit)
-- =============================================
CREATE PROCEDURE dbo.sp_DeleteDeliveredOrder
    @OrderID INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @status NVARCHAR(20);
    SELECT @status = Status FROM dbo.Orders WHERE OrderID = @OrderID;

    IF @status IS NULL
    BEGIN
        THROW 51001, 'Order not found', 1;
    END

    IF LOWER(@status) <> 'delivered'
    BEGIN
    THROW 51002, 'Order is not in Delivered status; cannot delete', 1;
    END

    -- Delete reviews (explicit)
    DELETE FROM dbo.Reviews WHERE OrderID = @OrderID;

    -- Delete order items (Order FK has ON DELETE CASCADE, but we clear explicitly)
    DELETE FROM dbo.OrderItems WHERE OrderID = @OrderID;

    -- Delete order
    DELETE FROM dbo.Orders WHERE OrderID = @OrderID;
END;
GO