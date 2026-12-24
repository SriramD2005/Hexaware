USE RetailFulfilmentDB;
GO

CREATE OR ALTER PROCEDURE dbo.usp_CreatePendingOrderFollowUps
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @OrderId INT;
    DECLARE order_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT order_id
        FROM [Order]
        WHERE order_status = 'PENDING'
          AND order_date < DATEADD(DAY, -3, SYSUTCDATETIME());

    OPEN order_cursor;
    FETCH NEXT FROM order_cursor INTO @OrderId;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        INSERT INTO FollowUp (order_id, follow_up_date, follow_up_status)
        VALUES (@OrderId, SYSUTCDATETIME(), 'PENDING');

        FETCH NEXT FROM order_cursor INTO @OrderId;
    END;

    CLOSE order_cursor;
    DEALLOCATE order_cursor;
END;
GO

EXEC dbo.usp_CreatePendingOrderFollowUps;

SELECT
    order_id,
    follow_up_date,
    follow_up_status
FROM FollowUp
ORDER BY follow_up_id;

INSERT INTO FollowUp (order_id, follow_up_date, follow_up_status)
SELECT
    o.order_id,
    SYSUTCDATETIME(),
    'PENDING'
FROM [Order] o
WHERE o.order_status = 'PENDING'
  AND o.order_date < DATEADD(DAY, -3, SYSUTCDATETIME())
  AND NOT EXISTS (
      SELECT 1
      FROM FollowUp f
      WHERE f.order_id = o.order_id
        AND f.follow_up_status = 'PENDING'
  );
GO
