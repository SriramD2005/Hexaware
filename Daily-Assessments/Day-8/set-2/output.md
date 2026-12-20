# Airline Seat Booking - Expected Output

## Booking transaction

| flight_id | seat_no | seat_status |
|---:|---|---|
| 101 | 14C | BOOKED |

| booking_id | flight_id | seat_no | passenger_id | fare |
|---:|---:|---|---:|---:|
| 9 | 101 | 14C | 5 | 250.00 |

## Fare ranks

| flight_number | passenger_name | fare | RANK | DENSE_RANK |
|---|---|---:|---:|---:|
| AX101 | Asha Rao | 500.00 | 1 | 1 |
| AX101 | Ben Das | 500.00 | 1 | 1 |
| AX101 | Cia Sen | 400.00 | 3 | 2 |
| AX101 | Dev Roy | 300.00 | 4 | 3 |
| AX101 | Ena Paul | 250.00 | 5 | 4 |
| AX202 | Asha Rao | 600.00 | 1 | 1 |
| AX202 | Ben Das | 450.00 | 2 | 2 |
| AX202 | Cia Sen | 450.00 | 2 | 2 |
| AX202 | Dev Roy | 300.00 | 4 | 3 |

## CTE report with running revenue

| booking_id | flight_number | passenger_name | fare | fare_rank | dense_fare_rank | running_revenue |
|---:|---|---|---:|---:|---:|---:|
| 1 | AX101 | Asha Rao | 500.00 | 1 | 1 | 500.00 |
| 2 | AX101 | Ben Das | 500.00 | 1 | 1 | 1000.00 |
| 3 | AX101 | Cia Sen | 400.00 | 3 | 2 | 1400.00 |
| 4 | AX101 | Dev Roy | 300.00 | 4 | 3 | 1700.00 |
| 9 | AX101 | Ena Paul | 250.00 | 5 | 4 | 1950.00 |
| 5 | AX202 | Asha Rao | 600.00 | 1 | 1 | 600.00 |
| 6 | AX202 | Ben Das | 450.00 | 2 | 2 | 1050.00 |
| 7 | AX202 | Cia Sen | 450.00 | 2 | 2 | 1500.00 |
| 8 | AX202 | Dev Roy | 300.00 | 4 | 3 | 1800.00 |
