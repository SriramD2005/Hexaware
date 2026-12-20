const returnsWithFeedback = [
    {
        $lookup: {
            from: "return_feedback",
            localField: "returnId",
            foreignField: "returnId",
            as: "feedback"
        }
    },
    {
        $lookup: {
            from: "return_customers",
            localField: "customerId",
            foreignField: "_id",
            as: "customer"
        }
    },
    { $unwind: "$customer" },
    {
        $project: {
            _id: 0,
            returnId: 1,
            customerName: "$customer.customerName",
            feedbackRating: { $first: "$feedback.rating" }
        }
    },
    { $sort: { returnId: 1 } }
];

const customersWithReturnFeedback = [
    {
        $lookup: {
            from: "returns",
            let: { customerKey: "$_id" },
            pipeline: [
                { $match: { $expr: { $eq: ["$customerId", "$$customerKey"] } } },
                {
                    $lookup: {
                        from: "return_feedback",
                        localField: "returnId",
                        foreignField: "returnId",
                        as: "feedback"
                    }
                },
                {
                    $project: {
                        _id: 0,
                        returnId: 1,
                        feedbackRating: { $first: "$feedback.rating" }
                    }
                },
                { $sort: { returnId: 1 } }
            ],
            as: "returns"
        }
    },
    {
        $project: {
            _id: 0,
            customerId: "$_id",
            customerName: 1,
            returnCount: { $size: "$returns" },
            returns: 1
        }
    },
    { $sort: { customerId: 1 } }
];

const storeRefundAndFeedbackTotals = [
    {
        $lookup: {
            from: "returns",
            let: { storeKey: "$_id" },
            pipeline: [
                { $match: { $expr: { $eq: ["$storeId", "$$storeKey"] } } },
                {
                    $lookup: {
                        from: "return_refunds",
                        localField: "returnId",
                        foreignField: "returnId",
                        as: "refunds"
                    }
                },
                {
                    $lookup: {
                        from: "return_feedback",
                        localField: "returnId",
                        foreignField: "returnId",
                        as: "feedback"
                    }
                },
                {
                    $set: {
                        refundAmount: {
                            $ifNull: [{ $arrayElemAt: ["$refunds.amount", 0] }, 0]
                        },
                        rating: { $arrayElemAt: ["$feedback.rating", 0] }
                    }
                }
            ],
            as: "returns"
        }
    },
    { $unwind: { path: "$returns", preserveNullAndEmptyArrays: true } },
    {
        $group: {
            _id: "$_id",
            storeName: { $first: "$storeName" },
            returnCount: {
                $sum: { $cond: [{ $ne: ["$returns.returnId", null] }, 1, 0] }
            },
            refundTotal: { $sum: { $ifNull: ["$returns.refundAmount", 0] } },
            averageRating: { $avg: "$returns.rating" }
        }
    },
    { $sort: { _id: 1 } },
    {
        $project: {
            _id: 0,
            storeId: "$_id",
            storeName: 1,
            returnCount: 1,
            refundTotal: 1,
            averageRating: 1
        }
    }
];

db.returns.aggregate(returnsWithFeedback).forEach(print);
db.return_customers.aggregate(customersWithReturnFeedback).forEach(print);
db.return_stores.aggregate(storeRefundAndFeedbackTotals).forEach(print);
