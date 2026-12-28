-- Run in an empty practice database. Re-running resets the data.
DROP TABLE IF EXISTS ErrorLog, Payment, Booking, Train, Passenger;
GO
CREATE TABLE Passenger (
    PassengerID INT PRIMARY KEY,
    Name        VARCHAR(50) NOT NULL,
    Wallet      DECIMAL(10,2) NOT NULL CHECK (Wallet >= 0)
);
CREATE TABLE Train (
    TrainID    INT PRIMARY KEY,
    TrainName  VARCHAR(50) NOT NULL,
    BaseFare   DECIMAL(10,2) NOT NULL,
    TotalSeats INT NOT NULL
);
CREATE TABLE Booking (
    BookingID   INT IDENTITY(1,1) PRIMARY KEY,
    PassengerID INT NOT NULL REFERENCES Passenger(PassengerID),
    TrainID     INT NOT NULL REFERENCES Train(TrainID),
    Seats       INT NOT NULL,
    Amount      DECIMAL(10,2) NOT NULL,
    Status      VARCHAR(10) NOT NULL   -- 'Booked' or 'Cancelled'
);
CREATE TABLE Payment (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    BookingID INT NOT NULL REFERENCES Booking(BookingID),
    Amount    DECIMAL(10,2) NOT NULL   -- negative = refund
);
CREATE TABLE ErrorLog (
    LogID        INT IDENTITY(1,1) PRIMARY KEY,
    PassengerID  INT,
    TrainID      INT,
    ErrorNumber  INT,
    ErrorMessage NVARCHAR(4000),
    LoggedAt     DATETIME2 DEFAULT SYSDATETIME()
);
GO
INSERT INTO Passenger VALUES
(1,'Anu',5000), (2,'Ravi',1000), (3,'Meena',10000), (4,'Kiran',0);

INSERT INTO Train VALUES
(1,'Coastal Express',500,10), (2,'Night Mail',800,4), (3,'New Line',300,50);

INSERT INTO Booking (PassengerID, TrainID, Seats, Amount, Status) VALUES
(1,1,2,1000,'Booked'),
(3,1,3,1500,'Booked'),
(3,2,4,3200,'Booked'),
(2,1,1,500,'Cancelled');

INSERT INTO Payment (BookingID, Amount) VALUES
(1,1000), (2,1500), (3,3200), (4,500), (4,-500);
GO

CREATE OR ALTER FUNCTION fn_seatFare(@TrainId INT, @AlreadyBooked INT)
RETURNS DECIMAL(8,2)
AS BEGIN
DECLARE @base INT = (SELECT BaseFare from Train WHERE TrainID = @TrainId);
DECLARE @totalSeats INT = (select totalSeats FROM Train WHERE @TrainId = TrainID);
IF @AlreadyBooked > 4.0/5 * @totalSeats
    RETURN CAST(@base * 1.5 AS decimal(8,2));
ELSE IF @AlreadyBooked > 1.0/2 * @totalSeats
    RETURN CAST(@base * 1.2 AS DECIMAL(8,2));
RETURN CAST(@base as decimal(8,2));
END;
GO
DECLARE @TrainId INT = (SELECT trainId from Train where BaseFare = (select max(BaseFare)
FROM Train));
SELECT trainId, dbo.fn_seatFare(@TrainId, 30)
FROM Train where trainId = @trainId;