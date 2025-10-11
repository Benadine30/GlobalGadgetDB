
CREATE TRIGGER dbo.trg_Orders_AfterUpdate_DecrementInventory
ON dbo.Orders
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT UPDATE(Status)
        RETURN;

    -- Check stock before decrement
    IF EXISTS (
        SELECT 1
        FROM dbo.Inventory inv
        INNER JOIN dbo.OrderItems oi ON inv.ProductID = oi.ProductID
        INNER JOIN inserted i ON oi.OrderID = i.OrderID
        INNER JOIN deleted d ON oi.OrderID = d.OrderID
        WHERE LOWER(i.Status) = 'shipped' AND LOWER(d.Status) <> 'shipped'
          AND inv.QuantityOnHand < oi.Quantity
    )
    BEGIN
        THROW 51020, 'Insufficient stock to ship one or more items in the order(s).', 1;
    END;

    -- Decrement stock for shipped orders
    UPDATE inv
    SET inv.QuantityOnHand = inv.QuantityOnHand - oi.Quantity
    FROM dbo.Inventory inv
    INNER JOIN dbo.OrderItems oi ON inv.ProductID = oi.ProductID
    INNER JOIN inserted i ON oi.OrderID = i.OrderID
    INNER JOIN deleted d ON oi.OrderID = d.OrderID
    WHERE LOWER(i.Status) = 'shipped' AND LOWER(d.Status) <> 'shipped';
END;
GO
