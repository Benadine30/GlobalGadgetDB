
-- ===============| Create Orders Table |================================
-- Status allowed: pending, processing, shipped, delivered, cancelled
-- OrderDate cannot be future
-- =======================================================================

CREATE TABLE dbo.Orders
(
    OrderID INT IDENTITY(1,1) NOT NULL,
    CustomerID INT NOT NULL,                    -- FK -> Customers
    OrderDate DATETIME2 NOT NULL CONSTRAINT DF_Orders_OrderDate DEFAULT SYSUTCDATETIME(),
    ShippingMethod NVARCHAR(100) NULL,
    Status NVARCHAR(20) NOT NULL CONSTRAINT DF_Orders_Status DEFAULT ('pending'),
    ShippingAddress NVARCHAR(250) NULL,
    ShippedDate DATETIME2 NULL,

    CONSTRAINT PK_Orders PRIMARY KEY CLUSTERED (OrderID ASC)
);
GO

-- FK Orders -> Customers
ALTER TABLE dbo.Orders
ADD CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID)
    REFERENCES dbo.Customers(CustomerID) ON DELETE NO ACTION;
GO

-- CHECK: Status allowed values
ALTER TABLE dbo.Orders ADD CONSTRAINT CK_Orders_Status CHECK (Status IN ('pending','processing','shipped','delivered','cancelled'));
GO

-- CHECK: OrderDate cannot be in future
ALTER TABLE dbo.Orders ADD CONSTRAINT CK_Orders_OrderDate CHECK (OrderDate <= GETDATE());
GO

-- Index on CustomerID
CREATE NONCLUSTERED INDEX IX_Orders_CustomerID ON dbo.Orders (CustomerID);
GO

-- Insert sample orders
INSERT INTO dbo.Orders (CustomerID, OrderDate, ShippingMethod, Status, ShippingAddress)
VALUES
(1, DATEADD(day,-40, SYSUTCDATETIME()), 'Courier', 'delivered', 'Storgatan 1, Stockholm'),
(2, DATEADD(day,-10, SYSUTCDATETIME()), 'Courier', 'delivered', 'Lilla Vägen 2, Malmö'),
(3, DATEADD(day,-5, SYSUTCDATETIME()), 'Postal', 'processing', 'Huvudgatan 3, Göteborg'),
(4, SYSUTCDATETIME(), 'Courier', 'pending', 'Torgvägen 4, Uppsala'), -- order today
(1, DATEADD(day,-2, SYSUTCDATETIME()), 'Courier', 'cancelled', 'Storgatan 1, Stockholm'),
(5, DATEADD(day,-1, SYSUTCDATETIME()), 'Pickup', 'shipped', 'Kajsavägen 5, Västerås'),
(6, DATEADD(day,-7, SYSUTCDATETIME()), 'Courier', 'delivered', 'Stadsvägen 6, Lund');
GO