const hourlyUsage = [
    { $match: { startedAt: { $type: "date" }, dataMb: { $type: "number" } } },
    {
        $group: {
            _id: {
                $dateTrunc: { date: "$startedAt", unit: "hour" }
            },
            totalDataMb: { $sum: "$dataMb" }
        }
    },
    { $sort: { _id: 1 } },
    { $project: { _id: 0, hour: "$_id", totalDataMb: 1 } }
];

const averageSessionLength = [
    { $match: { sessionMinutes: { $type: "number" } } },
    {
        $group: {
            _id: null,
            averageSessionMinutes: { $avg: "$sessionMinutes" },
            sessionCount: { $sum: 1 }
        }
    },
    { $sort: { _id: 1 } },
    { $project: { _id: 0, averageSessionMinutes: 1, sessionCount: 1 } }
];

const busiestCellTower = [
    { $match: { cellTower: { $type: "string" } } },
    {
        $group: {
            _id: "$cellTower",
            sessionCount: { $sum: 1 }
        }
    },
    { $sort: { sessionCount: -1, _id: 1 } },
    { $limit: 1 },
    { $project: { _id: 0, cellTower: "$_id", sessionCount: 1 } }
];

db.usage_events.aggregate(hourlyUsage).forEach(print);
db.usage_events.aggregate(averageSessionLength).forEach(print);
db.usage_events.aggregate(busiestCellTower).forEach(print);
