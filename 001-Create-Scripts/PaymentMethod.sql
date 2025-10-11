
-- ===============| Create PaymentMethods Table |==========================
-- (Reference lookup table for payment methods)
-- =======================================================================

CREATE TABLE dbo.PaymentMethods
(
    PaymentMethodID INT IDENTITY(1,1) NOT NULL,
    MethodName NVARCHAR(50) NOT NULL,

    CONSTRAINT PK_PaymentMethods PRIMARY KEY CLUSTERED (PaymentMethodID ASC)
        WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF),
    CONSTRAINT UQ_PaymentMethods_MethodName UNIQUE (MethodName)
) ON [PRIMARY];
GO

-- Nonclustered index on MethodName (useful for lookups)
CREATE NONCLUSTERED INDEX IX_PaymentMethods_MethodName
    ON dbo.PaymentMethods (MethodName);
GO

-- Seed common payment methods
INSERT INTO dbo.PaymentMethods (MethodName)
VALUES ('Credit Card'), ('PayPal'), ('Bank Transfer'), ('Apple Pay');
GO