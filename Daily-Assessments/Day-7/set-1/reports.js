const shipmentsWithEvents = [
    {
        $lookup: {
            from: "delivery_events",
            localField: "_id",
            foreignField: "shipmentId",
            as: "events"
        }
    },
    {
        $project: {
            _id: 1,
            carrierId: 1,
            customerId: 1,
            eventCount: { $size: "$events" },
            events: 1
        }
    },
    { $sort: { _id: 1 } }
];

const customersWithShipments = [
    {
        $lookup: {
            from: "logistics_shipments",
            localField: "_id",
            foreignField: "customerId",
            as: "shipments"
        }
    },
    {
        $project: {
            _id: 1,
            customerName: 1,
            shipmentCount: { $size: "$shipments" },
            shipmentIds: "$shipments._id"
        }
    },
    { $sort: { _id: 1 } }
];

const carrierDelayStats = [
    {
        $lookup: {
            from: "logistics_shipments",
            let: { carrierKey: "$_id" },
            pipeline: [
                {
                    $match: {
                        $expr: { $eq: ["$carrierId", "$$carrierKey"] },
                        deliveredAt: { $type: "date" }
                    }
                },
                {
                    $set: {
                        delayDays: {
                            $dateDiff: {
                                startDate: "$promisedDate",
                                endDate: "$deliveredAt",
                                unit: "day"
                            }
                        }
                    }
                },
                {
                    $group: {
                        _id: null,
                        shipmentCount: { $sum: 1 },
                        averageDelayDays: { $avg: "$delayDays" }
                    }
                }
            ],
            as: "delayStats"
        }
    },
    {
        $project: {
            _id: 1,
            carrierName: 1,
            shipmentCount: {
                $ifNull: [{ $first: "$delayStats.shipmentCount" }, 0]
            },
            averageDelayDays: {
                $ifNull: [{ $first: "$delayStats.averageDelayDays" }, null]
            }
        }
    },
    { $sort: { _id: 1 } }
];

db.logistics_shipments.aggregate(shipmentsWithEvents).forEach(print);
db.logistics_customers.aggregate(customersWithShipments).forEach(print);
db.logistics_carriers.aggregate(carrierDelayStats).forEach(print);
