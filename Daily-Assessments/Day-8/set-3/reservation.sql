USE RetailReservationDB;
GO

CREATE OR ALTER PROCEDURE dbo.ReserveOrder
    @CustomerId INT,
    @Lines dbo.OrderLineInput READONLY,
    @OrderDate DATE,
    @SimulatePaymentFailure BIT = 0,
    @OrderId INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        IF NOT EXISTS (SELECT 1 FROM Customer WHERE customer_id = @CustomerId)
            THROW 53001, 'Customer does not exist.', 1;
        IF NOT EXISTS (SELECT 1 FROM @Lines)
            THROW 53002, 'Order must contain at least one line.', 1;
        IF EXISTS (SELECT 1 FROM @Lines WHERE quantity <= 0)
            THROW 53005, 'Order quantities must be positive.', 1;

        INSERT INTO Orders (customer_id, order_date, order_status)
        VALUES (@CustomerId, @OrderDate, 'RESERVED');
        SET @OrderId = CONVERT(INT, SCOPE_IDENTITY());

        DECLARE @UpdatedProducts INT;
        DECLARE @RequestedProducts INT;

        UPDATE p
        SET stock = p.stock - line.quantity
        FROM Product p WITH (UPDLOCK, ROWLOCK)
        JOIN @Lines line ON line.product_id = p.product_id
        WHERE p.stock >= line.quantity;

        SET @UpdatedProducts = @@ROWCOUNT;

        SELECT @RequestedProducts = COUNT(*) FROM @Lines;
        IF @UpdatedProducts <> @RequestedProducts
            THROW 53003, 'Insufficient stock or unknown product.', 1;

        INSERT INTO OrderLine (order_id, product_id, quantity, unit_price)
        SELECT @OrderId, line.product_id, line.quantity, p.unit_price
        FROM @Lines line
        JOIN Product p ON p.product_id = line.product_id;

        IF @SimulatePaymentFailure = 1
            THROW 53004, 'Payment failed; reservation cancelled.', 1;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

DECLARE @RequestedLines dbo.OrderLineInput;
DECLARE @OrderId INT;

SELECT product_id, product_name, stock AS before_stock
FROM Product
WHERE product_id IN (1, 2)
ORDER BY product_id;

INSERT INTO @RequestedLines VALUES (1, 2), (2, 10);
BEGIN TRY
    EXEC dbo.ReserveOrder
        @CustomerId = 1,
        @Lines = @RequestedLines,
        @OrderDate = '2026-12-20',
        @OrderId = @OrderId OUTPUT;
END TRY
BEGIN CATCH
    PRINT CONCAT('Insufficient-stock rollback: ', ERROR_MESSAGE());
END CATCH;

SELECT product_id, product_name, stock AS after_insufficient_stock_rollback
FROM Product
WHERE product_id IN (1, 2)
ORDER BY product_id;
DELETE FROM @RequestedLines;

INSERT INTO @RequestedLines VALUES (1, 2), (2, 1);
BEGIN TRY
    EXEC dbo.ReserveOrder
        @CustomerId = 1,
        @Lines = @RequestedLines,
        @OrderDate = '2026-12-20',
        @SimulatePaymentFailure = 1,
        @OrderId = @OrderId OUTPUT;
END TRY
BEGIN CATCH
    PRINT CONCAT('Payment-failure rollback: ', ERROR_MESSAGE());
END CATCH;

SELECT product_id, product_name, stock AS after_payment_rollback
FROM Product
WHERE product_id IN (1, 2)
ORDER BY product_id;

EXEC dbo.ReserveOrder
    @CustomerId = 1,
    @Lines = @RequestedLines,
    @OrderDate = '2026-12-20',
    @SimulatePaymentFailure = 0,
    @OrderId = @OrderId OUTPUT;

SELECT @OrderId AS committed_order_id;
SELECT product_id, product_name, stock AS final_stock
FROM Product
WHERE product_id IN (1, 2)
ORDER BY product_id;
GO
