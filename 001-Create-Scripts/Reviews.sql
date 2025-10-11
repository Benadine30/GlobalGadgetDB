
-- ===============| Create Reviews Table |===============================
-- Link customers and products with an optional order reference
-- Rating 1..5
-- =======================================================================

CREATE TABLE dbo.Reviews
(
    ReviewID INT IDENTITY(1,1) NOT NULL,
    CustomerID INT NOT NULL,                    -- FK -> Customers
    ProductID INT NOT NULL,                     -- FK -> Products
    OrderID INT NULL,                           -- FK -> Orders (optional)
    Rating INT NOT NULL,
    ReviewText NVARCHAR(1000) NULL,
    ReviewDate DATETIME2 NOT NULL CONSTRAINT DF_Reviews_ReviewDate DEFAULT SYSUTCDATETIME(),

    CONSTRAINT PK_Reviews PRIMARY KEY CLUSTERED (ReviewID ASC)
);
GO

-- FKs
ALTER TABLE dbo.Reviews
ADD CONSTRAINT FK_Reviews_Customers FOREIGN KEY (CustomerID)
    REFERENCES dbo.Customers(CustomerID) ON DELETE CASCADE;
GO

ALTER TABLE dbo.Reviews
ADD CONSTRAINT FK_Reviews_Products FOREIGN KEY (ProductID)
    REFERENCES dbo.Products(ProductID) ON DELETE CASCADE;
GO

ALTER TABLE dbo.Reviews
ADD CONSTRAINT FK_Reviews_Orders FOREIGN KEY (OrderID)
    REFERENCES dbo.Orders(OrderID) ON DELETE SET NULL;
GO

-- CHECK: rating between 1 and 5
ALTER TABLE dbo.Reviews ADD CONSTRAINT CK_Reviews_Rating CHECK (Rating BETWEEN 1 AND 5);
GO

-- Insert some reviews
INSERT INTO dbo.Reviews (CustomerID, ProductID, OrderID, Rating, ReviewText)
VALUES
(1, 2, 1, 5, 'Excellent phone!'),
(2, 3, 2, 4, 'Great sound but a bit pricey'),
(6, 1, 7, 5, 'Very satisfied with the purchase');
GO