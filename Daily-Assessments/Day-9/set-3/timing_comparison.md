# Cursor versus Set-Based Timing

The cursor inserted one low-balance notification at a time. The set-based `INSERT...SELECT` inserted every matching subscriber notification in one statement.

Set-based processing is faster and needs less SQL Server engine work for this bulk notification task. The cursor took more execution time because each row requires a separate fetch and insert operation.

Example format for measuring both methods:

SET STATISTICS TIME ON;

DECLARE @Start DATETIME2 = SYSUTCDATETIME();
Run the cursor block from cursor.sql.
SELECT DATEDIFF(MICROSECOND, @Start, SYSUTCDATETIME()) AS cursor_microseconds;

DECLARE @SetStart DATETIME2 = SYSUTCDATETIME();
INSERT INTO Notification (subscriber_id, notification_text, notification_date, is_read)
SELECT subscriber_id, 'Your prepaid balance is below 50 units.', SYSUTCDATETIME(), 0
FROM Subscriber
WHERE subscriber_type = 'PREPAID' AND balance < 50;
SELECT DATEDIFF(MICROSECOND, @SetStart, SYSUTCDATETIME()) AS set_based_microseconds;
