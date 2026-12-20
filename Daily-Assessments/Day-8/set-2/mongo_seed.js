db.airline_seats.insertMany([
    { _id: "101-14C", flightId: 101, seatNo: "14C", status: "AVAILABLE" },
    { _id: "101-15A", flightId: 101, seatNo: "15A", status: "AVAILABLE" }
]);

db.airline_bookings.insertMany([
    { _id: 1, flightId: 101, seatNo: "12A", passengerId: 1, fare: 500 },
    { _id: 2, flightId: 101, seatNo: "12B", passengerId: 2, fare: 500 }
]);
