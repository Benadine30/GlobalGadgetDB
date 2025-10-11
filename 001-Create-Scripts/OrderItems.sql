
-- ===============| Create OrderItems Table |=============================
-- Holds line-level items: Quantity>0, UnitPrice>0, computed LineTotal
-- ON DELETE CASCADE when order removed
-- =======================================================================

CREATE TABLE dbo.OrderItems
(
    OrderItemID INT IDENTITY(1,1) NOT NULL,
    OrderID INT NOT NULL,                       -- FK -> Orders
    ProductID INT NOT NULL,                     -- FK -> Products
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    LineTotal AS (Quantity * UnitPrice) PERSISTED,

    CONSTRAINT PK_OrderItems PRIMARY KEY CLUSTERED (OrderItemID ASC)
);
GO

-- FK constraints

ALTER TABLE dbo.OrderItems
ADD CONSTRAINT FK_OrderItems_Orders FOREIGN KEY (OrderID)
    REFERENCES dbo.Orders(OrderID) ON DELETE CASCADE;
GO

ALTER TABLE dbo.OrderItems
ADD CONSTRAINT FK_OrderItems_Products FOREIGN KEY (ProductID)
    REFERENCES dbo.Products(ProductID) ON DELETE NO ACTION;
GO

-- CHECK constraints
ALTER TABLE dbo.OrderItems ADD CONSTRAINT CK_OrderItems_Quantity_Positive CHECK (Quantity > 0);
GO
ALTER TABLE dbo.OrderItems ADD CONSTRAINT CK_OrderItems_UnitPrice_Positive CHECK (UnitPrice > 0);
GO

-- Indexes for performance
CREATE NONCLUSTERED INDEX IX_OrderItems_OrderID ON dbo.OrderItems (OrderID);
CREATE NONCLUSTERED INDEX IX_OrderItems_ProductID ON dbo.OrderItems (ProductID);
GO

-- Insert order items (respecting ProductIDs inserted earlier)
INSERT INTO dbo.OrderItems (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 2, 1, 999.00),
(1, 6, 2, 9.99),
(2, 3, 1, 199.99),
(3, 7, 1, 399.00),
(4, 1, 1, 699.00),
(5, 5, 1, 59.99),
(6, 5, 2, 59.99),
(7, 1, 1, 699.00);
GO