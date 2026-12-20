USE AirlineBookingDB;
GO

-- Passenger ranks by fare per flight
SELECT
    f.flight_number,
    p.passenger_name,
    b.fare,
    RANK() OVER (
        PARTITION BY b.flight_id
        ORDER BY b.fare DESC
    ) AS fare_rank,
    DENSE_RANK() OVER (
        PARTITION BY b.flight_id
        ORDER BY b.fare DESC
    ) AS dense_fare_rank
FROM Booking b
JOIN Flight f ON f.flight_id = b.flight_id
JOIN Passenger p ON p.passenger_id = b.passenger_id
ORDER BY b.flight_id, b.fare DESC, b.booking_id;

-- CTE version with running revenue per flight
WITH FlightBookings AS (
    SELECT
        b.booking_id,
        b.flight_id,
        f.flight_number,
        p.passenger_name,
        b.fare
    FROM Booking b
    JOIN Flight f ON f.flight_id = b.flight_id
    JOIN Passenger p ON p.passenger_id = b.passenger_id
)
SELECT
    booking_id,
    flight_number,
    passenger_name,
    fare,
    RANK() OVER (PARTITION BY flight_id ORDER BY fare DESC) AS fare_rank,
    DENSE_RANK() OVER (PARTITION BY flight_id ORDER BY fare DESC) AS dense_fare_rank,
    SUM(fare) OVER (
        PARTITION BY flight_id
        ORDER BY booking_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_revenue
FROM FlightBookings
ORDER BY flight_id, booking_id;
GO
