# Airline Seat Booking - Two Sessions

Run each pair against seat `101-15A` after resetting it to `AVAILABLE`.

## READ COMMITTED without a locking read

Session A:

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
BEGIN TRANSACTION;
SELECT seat_status FROM Seat WHERE flight_id = 101 AND seat_no = '15A';
WAITFOR DELAY '00:00:05';
INSERT INTO Booking (flight_id, seat_no, passenger_id, fare, booked_at)
VALUES (101, '15A', 1, 250, SYSUTCDATETIME());
UPDATE Seat SET seat_status = 'BOOKED'
WHERE flight_id = 101 AND seat_no = '15A';
COMMIT;
```

Session B starts during A's wait:

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
BEGIN TRANSACTION;
SELECT seat_status FROM Seat WHERE flight_id = 101 AND seat_no = '15A';
INSERT INTO Booking (flight_id, seat_no, passenger_id, fare, booked_at)
VALUES (101, '15A', 2, 250, SYSUTCDATETIME());
UPDATE Seat SET seat_status = 'BOOKED'
WHERE flight_id = 101 AND seat_no = '15A';
COMMIT;
```

Both reads can see `AVAILABLE`. The unique `(flight_id, seat_no)` constraint allows one insert; the other session gets a duplicate-key error and must roll back.

## SERIALIZABLE with the booking check

Session A:

```sql
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
BEGIN TRANSACTION;
DECLARE @status VARCHAR(20);
SELECT @status = seat_status FROM Seat WITH (UPDLOCK, HOLDLOCK)
WHERE flight_id = 101 AND seat_no = '15A';
IF @status <> 'AVAILABLE'
BEGIN
    ROLLBACK;
    THROW 52002, 'Seat is already booked.', 1;
END;
WAITFOR DELAY '00:00:05';
INSERT INTO Booking (flight_id, seat_no, passenger_id, fare, booked_at)
VALUES (101, '15A', 1, 250, SYSUTCDATETIME());
UPDATE Seat SET seat_status = 'BOOKED'
WHERE flight_id = 101 AND seat_no = '15A';
COMMIT;
```

Session B runs the same guarded check:

```sql
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
BEGIN TRANSACTION;
DECLARE @status VARCHAR(20);
SELECT @status = seat_status
FROM Seat WITH (UPDLOCK, HOLDLOCK)
WHERE flight_id = 101 AND seat_no = '15A';

IF @status = 'AVAILABLE'
BEGIN
    INSERT INTO Booking (flight_id, seat_no, passenger_id, fare, booked_at)
    VALUES (101, '15A', 2, 250, SYSUTCDATETIME());
    UPDATE Seat SET seat_status = 'BOOKED'
    WHERE flight_id = 101 AND seat_no = '15A';
END;
COMMIT;
```

Session B waits on the seat key. After A commits, B reads `BOOKED` and exits without inserting. `booking_transaction.sql` uses these locking hints even at READ COMMITTED.

## Ranking output

`RANK` leaves gaps after ties; `DENSE_RANK` does not. For fares `500, 500, 400`, the ranks are `1, 1, 3` and the dense ranks are `1, 1, 2`.
