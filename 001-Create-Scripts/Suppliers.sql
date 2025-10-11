
-- ===============| Create Suppliers Table |==============================
-- Stores supplier catalog information (>=7 suppliers required)
-- =======================================================================

CREATE TABLE dbo.Suppliers
(
    SupplierID INT IDENTITY(1,1) NOT NULL,
    SupplierName NVARCHAR(150) NOT NULL,
    ContactName NVARCHAR(100) NULL,
    Phone NVARCHAR(30) NULL,
    Email NVARCHAR(150) NULL,
    Address NVARCHAR(250) NULL,
    CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Suppliers_CreatedAt DEFAULT SYSUTCDATETIME(),

    CONSTRAINT PK_Suppliers PRIMARY KEY CLUSTERED (SupplierID ASC),
    CONSTRAINT UQ_Suppliers_SupplierName UNIQUE (SupplierName)
) ON [PRIMARY];
GO

CREATE NONCLUSTERED INDEX IX_Suppliers_Email ON dbo.Suppliers (Email) WHERE Email IS NOT NULL;
GO

-- seed suppliers (seven rows)
INSERT INTO dbo.Suppliers (SupplierName, ContactName, Phone, Email, Address)
VALUES
('North Tech Supplies','Anna Berg','+46 70 111 0001','anna@northtech.se','Stockholm, Sweden'),
('East Electronics','Wei Zhang','+46 70 222 0002','wei@eastel.se','Malmö, Sweden'),
('Premium Gadgets Co','Olivia Brown','+46 70 333 0003','olivia@premiumgadgets.com','Gothenburg, Sweden'),
('Accessory World','Carlos Silva','+46 70 444 0004','carlos@accworld.se','Uppsala, Sweden'),
('SmartHome Ltd','Emma Johansson','+46 70 555 0005','emma@smarthome.se','Västerås, Sweden'),
('MobileMasters','Lukas Fischer','+46 70 666 0006','lukas@mobilemasters.se','Lund, Sweden'),
('GlobalParts','Nina Petrova','+46 70 777 0007','nina@globalparts.se','Örebro, Sweden');
GO