
-- =======================================================================
-- TRIGGERS: inventory adjustments on status transitions (set-based)
-- - trg_Orders_AfterUpdate: handle change to 'shipped' or 'cancelled'
-- Important: triggers are written to be set-based (handle multi-row updates)
-- =======================================================================

-- Trigger: when order status becomes 'cancelled' -> restore inventory
CREATE TRIGGER dbo.trg_Orders_AfterUpdate_RestoreInventory
ON dbo.Orders
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Only proceed when Status changed
    IF NOT UPDATE(Status)
        RETURN;

        -- Handle rows that changed FROM something else TO 'cancelled'
    ;WITH changedToCancelled AS (
        SELECT i.OrderID
        FROM inserted i
        JOIN deleted d ON i.OrderID = d.OrderID
        WHERE LOWER(i.Status) = 'cancelled' AND LOWER(d.Status) <> 'cancelled'
    )
    -- Add back quantities for each product on the cancelled orders
    UPDATE inv
    SET inv.QuantityOnHand = inv.QuantityOnHand + oi.Quantity
    FROM dbo.Inventory inv
    INNER JOIN dbo.OrderItems oi ON inv.ProductID = oi.ProductID
    INNER JOIN changedToCancelled c ON oi.OrderID = c.OrderID;
END;
GO