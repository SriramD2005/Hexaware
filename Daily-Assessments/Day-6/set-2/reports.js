const claimsPerStatus = [
    { $group: { _id: "$status", claimCount: { $sum: 1 } } },
    { $sort: { _id: 1 } },
    { $project: { _id: 0, status: "$_id", claimCount: 1 } }
];

const averageSettlementTime = [
    {
        $match: {
            settledAt: { $type: "date" },
            submittedAt: { $type: "date" }
        }
    },
    {
        $set: {
            settlementDays: {
                $dateDiff: {
                    startDate: "$submittedAt",
                    endDate: "$settledAt",
                    unit: "day"
                }
            }
        }
    },
    {
        $group: {
            _id: null,
            averageSettlementDays: { $avg: "$settlementDays" }
        }
    },
    { $project: { _id: 0, averageSettlementDays: 1 } }
];

const topDamageCategories = [
    {
        $group: {
            _id: "$damageCategory",
            claimCount: { $sum: 1 }
        }
    },
    { $sort: { claimCount: -1, _id: 1 } },
    { $limit: 3 },
    { $project: { _id: 0, damageCategory: "$_id", claimCount: 1 } }
];

db.claims_notes.aggregate(claimsPerStatus).forEach(print);
db.claims_notes.aggregate(averageSettlementTime).forEach(print);
db.claims_notes.aggregate(topDamageCategories).forEach(print);
