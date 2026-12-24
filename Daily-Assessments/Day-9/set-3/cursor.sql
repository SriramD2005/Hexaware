USE TelecomBalanceDB;
GO

DECLARE @SubscriberId INT;
DECLARE @SubscriberName VARCHAR(100);

DECLARE subscriber_cursor CURSOR LOCAL FAST_FORWARD FOR
    SELECT subscriber_id, subscriber_name
    FROM Subscriber
    WHERE subscriber_type = 'PREPAID'
      AND balance < 50;

OPEN subscriber_cursor;
FETCH NEXT FROM subscriber_cursor INTO @SubscriberId, @SubscriberName;

WHILE @@FETCH_STATUS = 0
BEGIN
    INSERT INTO Notification
        (subscriber_id, notification_text, notification_date, is_read)
    VALUES
        (@SubscriberId, 'Your prepaid balance is below 50 units.', SYSUTCDATETIME(), 0);

    FETCH NEXT FROM subscriber_cursor INTO @SubscriberId, @SubscriberName;
END;

CLOSE subscriber_cursor;
DEALLOCATE subscriber_cursor;

INSERT INTO Notification
    (subscriber_id, notification_text, notification_date, is_read)
SELECT
    subscriber_id,
    'Your prepaid balance is below 50 units.',
    SYSUTCDATETIME(),
    0
FROM Subscriber
WHERE subscriber_type = 'PREPAID'
  AND balance < 50
  AND NOT EXISTS (
      SELECT 1
      FROM Notification n
      WHERE n.subscriber_id = Subscriber.subscriber_id
        AND n.notification_text = 'Your prepaid balance is below 50 units.'
        AND n.is_read = 0
  );

SELECT * FROM Notification;
GO
