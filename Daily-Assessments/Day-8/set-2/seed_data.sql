USE AirlineBookingDB;
GO

INSERT INTO Flight VALUES
(101, 'AX101'), (102, 'AX202');

INSERT INTO Passenger VALUES
(1, 'Asha Rao'), (2, 'Ben Das'), (3, 'Cia Sen'),
(4, 'Dev Roy'), (5, 'Ena Paul');

INSERT INTO Seat VALUES
(101, '12A', 'BOOKED'), (101, '12B', 'BOOKED'),
(101, '12C', 'BOOKED'), (101, '12D', 'BOOKED'),
(101, '14C', 'AVAILABLE'), (101, '15A', 'AVAILABLE'),
(102, '1A', 'BOOKED'), (102, '1B', 'BOOKED'),
(102, '1C', 'BOOKED'), (102, '1D', 'BOOKED');

INSERT INTO Booking (flight_id, seat_no, passenger_id, fare, booked_at) VALUES
(101, '12A', 1, 500.00, '2026-12-01T09:00:00'),
(101, '12B', 2, 500.00, '2026-12-01T09:05:00'),
(101, '12C', 3, 400.00, '2026-12-01T09:10:00'),
(101, '12D', 4, 300.00, '2026-12-01T09:15:00'),
(102, '1A', 1, 600.00, '2026-12-02T09:00:00'),
(102, '1B', 2, 450.00, '2026-12-02T09:05:00'),
(102, '1C', 3, 450.00, '2026-12-02T09:10:00'),
(102, '1D', 4, 300.00, '2026-12-02T09:15:00');
GO
