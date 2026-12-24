USE RetailFulfilmentDB;
GO

CREATE SEQUENCE dbo.OrderNumberSequence AS INT START WITH 2001 INCREMENT BY 1;
GO

CREATE OR ALTER PROCEDURE dbo.usp_PlaceOrder
    @CustomerId INT,
    @ProductId INT,
    @Quantity INT,
    @OrderNumber VARCHAR(20) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        IF NOT EXISTS (SELECT 1 FROM Customer WHERE customer_id = @CustomerId)
            THROW 52001, 'Customer does not exist.', 1;

        DECLARE @Stock INT;
        DECLARE @Price DECIMAL(10, 2);

        SELECT @Stock = stock_quantity, @Price = selling_price
        FROM Product WITH (UPDLOCK, HOLDLOCK)
        WHERE product_id = @ProductId;

        IF @Stock IS NULL
            THROW 52002, 'Product does not exist.', 1;
        IF @Quantity <= 0
            THROW 52003, 'Quantity must be greater than zero.', 1;
        IF @Stock < @Quantity
            THROW 52004, 'Insufficient stock.', 1;

        SET @OrderNumber = 'ORD-' + CONVERT(VARCHAR(20), NEXT VALUE FOR dbo.OrderNumberSequence);

        INSERT INTO [Order] (order_number, customer_id, order_date, order_status)
        VALUES (@OrderNumber, @CustomerId, SYSUTCDATETIME(), 'PENDING');

        DECLARE @OrderId INT = SCOPE_IDENTITY();

        INSERT INTO OrderLine (order_id, product_id, quantity, line_price)
        VALUES (@OrderId, @ProductId, @Quantity, @Price);

        UPDATE Product
        SET stock_quantity = stock_quantity - @Quantity
        WHERE product_id = @ProductId;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_OrderTotalWithTax
(
    @OrderId INT,
    @TaxRate DECIMAL(5, 2)
)
RETURNS DECIMAL(12, 2)
AS
BEGIN
    DECLARE @Total DECIMAL(12, 2);

    SELECT @Total = SUM(quantity * line_price)
    FROM OrderLine
    WHERE order_id = @OrderId;

    RETURN ISNULL(@Total, 0) * (1 + @TaxRate);
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_CustomerOrders
(
    @CustomerId INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        o.order_id,
        o.order_number,
        o.order_date,
        o.order_status,
        dbo.fn_OrderTotalWithTax(o.order_id, 0.05) AS total_with_tax
    FROM [Order] o
    WHERE o.customer_id = @CustomerId
);
GO

DECLARE @OrderNumber VARCHAR(20);
EXEC dbo.usp_PlaceOrder
    @CustomerId = 1,
    @ProductId = 102,
    @Quantity = 2,
    @OrderNumber = @OrderNumber OUTPUT;

SELECT @OrderNumber AS order_number;
SELECT * FROM dbo.fn_CustomerOrders(1);
GO
