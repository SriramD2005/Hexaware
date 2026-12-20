const session = db.getMongo().startSession();
const airlineDb = session.getDatabase("AirlineBookingMongo");

const flightId = 101;
const seatNo = "14C";
const passengerId = 5;
const fare = 250;
const seatId = flightId + "-" + seatNo;

try {
    session.withTransaction(() => {
        const seat = airlineDb.airline_seats.findOneAndUpdate(
            { _id: seatId, status: "AVAILABLE" },
            { $set: { status: "BOOKED" } },
            { returnDocument: "after" }
        );
        if (seat === null) {
            throw new Error("Seat is missing or already booked");
        }

        airlineDb.airline_bookings.insertOne({
            flightId,
            seatNo,
            passengerId,
            fare,
            bookedAt: new Date()
        });
    }, {
        readConcern: { level: "snapshot" },
        writeConcern: { w: "majority" },
        readPreference: "primary"
    });

    print("Booking committed for " + seatId);
} finally {
    session.endSession();
}
