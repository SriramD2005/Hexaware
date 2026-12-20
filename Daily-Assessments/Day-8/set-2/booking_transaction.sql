USE AirlineBookingDB;
GO

CREATE OR ALTER PROCEDURE dbo.BookSeat
    @FlightId INT,
    @SeatNo VARCHAR(5),
    @PassengerId INT,
    @Fare DECIMAL(10, 2),
    @BookedAt DATETIME2 = NULL,
    @BookingId INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF @BookedAt IS NULL
        SET @BookedAt = SYSUTCDATETIME();

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @SeatStatus VARCHAR(20);
        SELECT @SeatStatus = seat_status
        FROM Seat WITH (UPDLOCK, HOLDLOCK)
        WHERE flight_id = @FlightId AND seat_no = @SeatNo;

        IF @SeatStatus IS NULL
            THROW 52001, 'Seat does not exist.', 1;
        IF @SeatStatus <> 'AVAILABLE'
            THROW 52002, 'Seat is already booked.', 1;

        INSERT INTO Booking (flight_id, seat_no, passenger_id, fare, booked_at)
        VALUES (@FlightId, @SeatNo, @PassengerId, @Fare, @BookedAt);
        SET @BookingId = CONVERT(INT, SCOPE_IDENTITY());

        UPDATE Seat
        SET seat_status = 'BOOKED'
        WHERE flight_id = @FlightId
          AND seat_no = @SeatNo
          AND seat_status = 'AVAILABLE';

        IF @@ROWCOUNT <> 1
            THROW 52003, 'Seat was taken by another booking.', 1;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

DECLARE @BookingId INT;
BEGIN TRY
    EXEC dbo.BookSeat
        @FlightId = 101,
        @SeatNo = '14C',
        @PassengerId = 5,
        @Fare = 250.00,
        @BookedAt = '2026-12-20T12:00:00',
        @BookingId = @BookingId OUTPUT;
    PRINT CONCAT('Booking committed: ', @BookingId);
END TRY
BEGIN CATCH
    PRINT CONCAT('Booking failed: ', ERROR_MESSAGE());
END CATCH;

SELECT flight_id, seat_no, seat_status
FROM Seat
WHERE flight_id = 101 AND seat_no = '14C';

SELECT booking_id, flight_id, seat_no, passenger_id, fare
FROM Booking
WHERE flight_id = 101 AND seat_no = '14C';
GO
