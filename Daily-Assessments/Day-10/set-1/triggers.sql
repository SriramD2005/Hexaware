USE RetailPriceAuditDB;
GO

CREATE OR ALTER TRIGGER dbo.trg_Product_PriceAudit
ON dbo.Product
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(product_price)
    BEGIN
        INSERT INTO dbo.PriceAudit
            (product_id, old_price, new_price, changed_by, changed_at)
        SELECT
            i.product_id,
            d.product_price,
            i.product_price,
            SUSER_SNAME(),
            SYSUTCDATETIME()
        FROM inserted i
        JOIN deleted d ON d.product_id = i.product_id
        WHERE i.product_price <> d.product_price;
    END;
END;
GO

CREATE OR ALTER TRIGGER dbo.trg_Product_ValidatePrice
ON dbo.Product
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        WHERE i.product_price < i.cost_price
    )
    BEGIN
        INSERT INTO dbo.RejectedPriceAttempt
            (product_id, attempted_price, attempted_by, attempted_at)
        SELECT
            i.product_id,
            i.product_price,
            SUSER_SNAME(),
            SYSUTCDATETIME()
        FROM inserted i
        WHERE i.product_price < i.cost_price;

        RAISERROR('Price update rejected because at least one price is below cost.', 10, 1);
        RETURN;
    END;

    UPDATE p
    SET product_name = i.product_name,
        cost_price = i.cost_price,
        product_price = i.product_price
    FROM dbo.Product p
    JOIN inserted i ON i.product_id = p.product_id;
END;
GO

CREATE OR ALTER TRIGGER dbo.trg_PriceAudit_Protect
ON dbo.PriceAudit
INSTEAD OF UPDATE, DELETE
AS
BEGIN
    THROW 53002, 'Price audit rows cannot be changed or deleted.', 1;
END;
GO
