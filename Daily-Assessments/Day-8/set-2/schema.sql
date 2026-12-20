IF DB_ID('AirlineBookingDB') IS NULL
    CREATE DATABASE AirlineBookingDB;
GO

USE AirlineBookingDB;
GO

CREATE TABLE Flight (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE Passenger (
    passenger_id INT PRIMARY KEY,
    passenger_name VARCHAR(100) NOT NULL
);

CREATE TABLE Seat (
    flight_id INT NOT NULL,
    seat_no VARCHAR(5) NOT NULL,
    seat_status VARCHAR(20) NOT NULL,
    CONSTRAINT PK_Seat PRIMARY KEY (flight_id, seat_no),
    CONSTRAINT FK_Seat_Flight FOREIGN KEY (flight_id) REFERENCES Flight(flight_id)
);

CREATE TABLE Booking (
    booking_id INT IDENTITY(1, 1) PRIMARY KEY,
    flight_id INT NOT NULL,
    seat_no VARCHAR(5) NOT NULL,
    passenger_id INT NOT NULL,
    fare DECIMAL(10, 2) NOT NULL,
    booked_at DATETIME2 NOT NULL,
    CONSTRAINT UQ_Booking_FlightSeat UNIQUE (flight_id, seat_no),
    CONSTRAINT FK_Booking_Seat FOREIGN KEY (flight_id, seat_no)
        REFERENCES Seat(flight_id, seat_no),
    CONSTRAINT FK_Booking_Passenger
        FOREIGN KEY (passenger_id) REFERENCES Passenger(passenger_id)
);
GO
