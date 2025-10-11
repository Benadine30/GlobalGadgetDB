
-- ===============| Create Customers Table |==============================
-- Stores customer accounts: Username UNIQUE, hashed password field
-- =======================================================================

CREATE TABLE dbo.Customers
(
    CustomerID INT IDENTITY(1,1) NOT NULL,
    Username NVARCHAR(50) NOT NULL,
    PasswordHash NVARCHAR(256) NOT NULL,     -- store salted hash in application
    FullName NVARCHAR(150) NOT NULL,
    BillingAddress NVARCHAR(250) NOT NULL,
    DateOfBirth DATE NOT NULL,
    PreferredPaymentMethodID INT NULL,       -- FK -> PaymentMethods
    Email NVARCHAR(150) NULL,
    Phone NVARCHAR(30) NULL,
    CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Customers_CreatedAt DEFAULT SYSUTCDATETIME(),
    IsActive BIT NOT NULL CONSTRAINT DF_Customers_IsActive DEFAULT (1),

    CONSTRAINT PK_Customers PRIMARY KEY CLUSTERED (CustomerID ASC),
    CONSTRAINT UQ_Customers_Username UNIQUE (Username)
);
GO

-- FK to PaymentMethods
ALTER TABLE dbo.Customers
ADD CONSTRAINT FK_Customers_PaymentMethod FOREIGN KEY (PreferredPaymentMethodID)
    REFERENCES dbo.PaymentMethods(PaymentMethodID) ON DELETE SET NULL;
GO

-- Indexes for quick lookup
CREATE NONCLUSTERED INDEX IX_Customers_Email ON dbo.Customers (Email) WHERE Email IS NOT NULL;
GO

-- Seed some customers (7 customers)
INSERT INTO dbo.Customers (Username, PasswordHash, FullName, BillingAddress, DateOfBirth, PreferredPaymentMethodID, Email, Phone)
VALUES
('alice','HASHED_PW_1','Alice Smith','Storgatan 1, Stockholm','1970-05-10',1,'alice@example.com','070-1110001'),
('bob','HASHED_PW_2','Bob Andersson','Lilla Vägen 2, Malmö','1988-03-22',2,'bob@example.com','070-1110002'),
('carol','HASHED_PW_3','Carol Svensson','Huvudgatan 3, Göteborg','1965-08-15',1,'carol@example.com','070-1110003'),
('dan','HASHED_PW_4','Dan Nilsson','Torgvägen 4, Uppsala','1995-12-08',3,'dan@example.com','070-1110004'),
('eva','HASHED_PW_5','Eva Larsson','Kajsavägen 5, Västerås','1979-11-30',2,'eva@example.com','070-1110005'),
('fred','HASHED_PW_6','Fred Karlsson','Stadsvägen 6, Lund','1982-07-02',1,'fred@example.com','070-1110006'),
('gina','HASHED_PW_7','Gina Olsson','Kyrkogatan 7, Örebro','1958-01-20',4,'gina@example.com','070-1110007');
GO
