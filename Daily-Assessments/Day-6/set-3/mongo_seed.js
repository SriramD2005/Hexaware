db.usage_events.insertMany([
    {
        _id: 1,
        subscriberId: 101,
        startedAt: ISODate("2026-12-01T10:15:00Z"),
        sessionMinutes: 2,
        dataMb: 300,
        cellTower: "T1"
    },
    {
        _id: 2,
        subscriberId: 101,
        startedAt: ISODate("2026-12-01T10:45:00Z"),
        sessionMinutes: 3,
        dataMb: 400,
        cellTower: "T1"
    },
    {
        _id: 3,
        subscriberId: 101,
        startedAt: ISODate("2026-12-01T12:15:00Z"),
        sessionMinutes: 1,
        dataMb: 500,
        cellTower: "T2"
    },
    {
        _id: 4,
        subscriberId: 102,
        startedAt: ISODate("2026-12-01T11:10:00Z"),
        sessionMinutes: 4,
        dataMb: 1200,
        cellTower: "T2"
    },
    {
        _id: 5,
        subscriberId: 102,
        startedAt: ISODate("2026-12-01T11:50:00Z"),
        sessionMinutes: 3,
        dataMb: null,
        cellTower: "T2"
    },
    {
        _id: 6,
        subscriberId: 103,
        startedAt: ISODate("2026-12-01T12:00:00Z"),
        sessionMinutes: 10,
        dataMb: 2000,
        cellTower: "T3"
    },
    {
        _id: 7,
        subscriberId: 104,
        startedAt: ISODate("2026-12-01T13:15:00Z"),
        sessionMinutes: 1,
        dataMb: 400,
        cellTower: "T1"
    }
]);
