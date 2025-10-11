
-- ===============| Create Products Table |===============================
-- Price must be > 0, ProductName unique per supplier optionally
-- =======================================================================

CREATE TABLE dbo.Products
(
    ProductID INT IDENTITY(1,1) NOT NULL,
    ProductName NVARCHAR(200) NOT NULL,
    Category NVARCHAR(100) NOT NULL,
    SupplierID INT NOT NULL,                    -- FK -> Suppliers
    Price DECIMAL(10,2) NOT NULL,
    Description NVARCHAR(500) NULL,
    CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Products_CreatedAt DEFAULT SYSUTCDATETIME(),

    CONSTRAINT PK_Products PRIMARY KEY CLUSTERED (ProductID ASC)
);
GO

-- FK constraint for Supplier - cascade not used (supplier deletion should be controlled)
ALTER TABLE dbo.Products
ADD CONSTRAINT FK_Products_Suppliers FOREIGN KEY (SupplierID)
    REFERENCES dbo.Suppliers(SupplierID) ON DELETE NO ACTION;
GO

-- Unique index: product name + supplier (prevents duplicate product names per supplier)
CREATE UNIQUE NONCLUSTERED INDEX UQ_Products_NameSupplier
    ON dbo.Products (ProductName, SupplierID);
GO

-- CHECK for Price > 0
ALTER TABLE dbo.Products ADD CONSTRAINT CK_Products_Price_Positive CHECK (Price > 0);
GO

-- Index on Category for filtering
CREATE NONCLUSTERED INDEX IX_Products_Category ON dbo.Products (Category);
GO

-- Seed products (7 products)
INSERT INTO dbo.Products (ProductName, Category, SupplierID, Price, Description)
VALUES
('XPhone 12','Electronics',6,699.00,'Smartphone with 6.1-inch display'),
('XPhone 12 Pro','Premium',3,999.00,'Premium smartphone with extra features'),
('GadgetPro Headphones','Electronics',2,199.99,'Noise-cancelling headphones'),
('SmartHome Sensor','Electronics',5,49.50,'Temperature and motion sensor'),
('Premium Power Bank','Premium',3,59.99,'High-capacity power bank'),
('USB-C Cable','Accessories',4,9.99,'1.2m braided cable'),
('4K Ultra Monitor','Electronics',1,399.00,'27-inch 4K monitor');
GO