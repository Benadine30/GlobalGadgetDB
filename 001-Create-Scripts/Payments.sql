
-- ===============| Create Payments Table |===============================
-- Patterned after your example: payments for orders / customers
-- - amount >= 0
-- - payment_date <= GETDATE()
-- - payment_method constrained by PaymentMethods table
-- - transaction_id unique
-- =======================================================================

CREATE TABLE dbo.Payments
(
    PaymentID INT IDENTITY(1,1) NOT NULL,
    OrderID INT NULL,                           -- FK -> Orders (nullable: maybe pre-order payment)
    CustomerID INT NOT NULL,                    -- FK -> Customers
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMethod NVARCHAR(50) NOT NULL,
    TransactionID NVARCHAR(100) NOT NULL,
    PaymentDescription NVARCHAR(255) NULL,
    PaymentDate DATETIME2 NOT NULL CONSTRAINT DF_Payments_PaymentDate DEFAULT SYSUTCDATETIME(),

    
    CONSTRAINT PK_Payments PRIMARY KEY CLUSTERED (PaymentID ASC)
);
GO

-- FKs
ALTER TABLE dbo.Payments
ADD CONSTRAINT FK_Payments_Customer FOREIGN KEY (CustomerID)
    REFERENCES dbo.Customers(CustomerID) ON DELETE CASCADE;
GO

ALTER TABLE dbo.Payments
ADD CONSTRAINT FK_Payments_Order FOREIGN KEY (OrderID)
    REFERENCES dbo.Orders(OrderID) ON DELETE SET NULL;
GO

-- Nonclustered indexes for common lookups
CREATE NONCLUSTERED INDEX IX_Payments_CustomerID ON dbo.Payments (CustomerID);
CREATE NONCLUSTERED INDEX IX_Payments_PaymentDate ON dbo.Payments (PaymentDate);
CREATE NONCLUSTERED INDEX IX_Payments_PaymentMethod ON dbo.Payments (PaymentMethod);
GO

-- Unique index for TransactionID
CREATE UNIQUE NONCLUSTERED INDEX UQ_Payments_TransactionID ON dbo.Payments (TransactionID);
GO

-- CHECK constraints:
-- Amount must not be negative
ALTER TABLE dbo.Payments ADD CONSTRAINT CK_Payments_Amount CHECK (Amount >= 0);
GO

-- PaymentDate must not be in the future
ALTER TABLE dbo.Payments ADD CONSTRAINT CK_Payments_PaymentDate CHECK (PaymentDate <= GETDATE());
GO
-- Payment method must be one of the allowed methods currently in PaymentMethods table
-- We'll enforce via CHECK for a known set AND recommend referential approach in comments.
ALTER TABLE dbo.Payments ADD CONSTRAINT CK_Payments_PaymentMethod CHECK (PaymentMethod IN ('Credit Card','PayPal','Bank Transfer','Apple Pay'));
GO

-- seed some payments
INSERT INTO dbo.Payments
    (OrderID, CustomerID, Amount, PaymentMethod, TransactionID, PaymentDescription, PaymentDate)
VALUES
    (1,1,1098.00,'Credit Card','TXN-1001','Order payment','2024-06-01'),
    (2,2,199.99,'PayPal','TXN-1002','Order payment','2024-07-15'),
    (NULL,4,699.00,'Bank Transfer','TXN-1003','Pre-order deposit',SYSUTCDATETIME());
GO


