db.claims_notes.insertMany([
    {
        _id: "N1001",
        claimId: "CL1001",
        status: "settled",
        submittedAt: ISODate("2026-12-01T10:00:00Z"),
        settledAt: ISODate("2026-12-05T10:00:00Z"),
        damageCategory: "Water",
        settlementAmount: 300
    },
    {
        _id: "N1002",
        claimId: "CL1002",
        status: "under_review",
        submittedAt: ISODate("2026-12-02T10:00:00Z"),
        settledAt: null,
        damageCategory: "Theft",
        settlementAmount: 0
    },
    {
        _id: "N1003",
        claimId: "CL1003",
        status: "settled",
        submittedAt: ISODate("2026-12-03T10:00:00Z"),
        settledAt: ISODate("2026-12-13T10:00:00Z"),
        damageCategory: "Fire",
        settlementAmount: 500
    },
    {
        _id: "N1004",
        claimId: "CL1004",
        status: "settled",
        submittedAt: ISODate("2026-12-04T10:00:00Z"),
        settledAt: ISODate("2026-12-07T10:00:00Z"),
        damageCategory: "Water",
        settlementAmount: 100
    },
    {
        _id: "N1005",
        claimId: "CL1005",
        status: "rejected",
        submittedAt: ISODate("2026-12-05T10:00:00Z"),
        settledAt: null,
        damageCategory: "Theft",
        settlementAmount: 0
    },
    {
        _id: "N1006",
        claimId: "CL1006",
        status: "settled",
        submittedAt: ISODate("2026-12-06T10:00:00Z"),
        settledAt: ISODate("2026-12-08T10:00:00Z"),
        damageCategory: "Fire",
        settlementAmount: 300
    }
]);
