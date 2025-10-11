
-- ===============| Create Inventory Table |==============================
-- One row per product; QuantityOnHand>=0
-- =======================================================================

CREATE TABLE dbo.Inventory
(
    ProductID INT NOT NULL,                     -- PK + FK -> Products
    QuantityOnHand INT NOT NULL,
    ReorderLevel INT NOT NULL CONSTRAINT DF_Inventory_ReorderLevel DEFAULT (5),

    CONSTRAINT PK_Inventory_ProductID PRIMARY KEY CLUSTERED (ProductID ASC)
);
GO

-- FK Inventory -> Products
ALTER TABLE dbo.Inventory
ADD CONSTRAINT FK_Inventory_Products FOREIGN KEY (ProductID)
    REFERENCES dbo.Products(ProductID) ON DELETE CASCADE;
GO

-- CHECK constraint: non-negative quantity
ALTER TABLE dbo.Inventory ADD CONSTRAINT CK_Inventory_Qty_NonNegative CHECK (QuantityOnHand >= 0);
GO

-- Seed inventory (matching ProductIDs 1..7)
INSERT INTO dbo.Inventory (ProductID, QuantityOnHand, ReorderLevel)
VALUES
(1,50,10),
(2,20,5),
(3,40,8),
(4,100,20),
(5,15,5),
(6,200,50),
(7,12,3);
GO