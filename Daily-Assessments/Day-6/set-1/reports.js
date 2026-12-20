const monthWiseSales = [
    { $unwind: "$items" },
    {
        $set: {
            salesMonth: {
                $dateToString: { format: "%Y-%m", date: "$orderDate" }
            },
            lineRevenue: {
                $multiply: ["$items.quantity", "$items.unitPrice"]
            }
        }
    },
    {
        $group: {
            _id: "$salesMonth",
            sales: { $sum: "$lineRevenue" }
        }
    },
    { $sort: { _id: 1 } },
    { $project: { _id: 0, month: "$_id", sales: 1 } }
];

const topProducts = [
    { $unwind: "$items" },
    {
        $group: {
            _id: "$items.productId",
            productName: { $first: "$items.productName" },
            revenue: {
                $sum: {
                    $multiply: ["$items.quantity", "$items.unitPrice"]
                }
            }
        }
    },
    { $sort: { revenue: -1, _id: 1 } },
    { $limit: 5 },
    {
        $project: {
            _id: 0,
            productId: "$_id",
            productName: 1,
            revenue: 1
        }
    }
];

const averageBasketByCity = [
    {
        $set: {
            basketValue: {
                $reduce: {
                    input: "$items",
                    initialValue: 0,
                    in: {
                        $add: [
                            "$$value",
                            {
                                $multiply: [
                                    "$$this.quantity",
                                    "$$this.unitPrice"
                                ]
                            }
                        ]
                    }
                }
            }
        }
    },
    {
        $group: {
            _id: "$city",
            averageBasket: { $avg: "$basketValue" }
        }
    },
    { $sort: { _id: 1 } },
    { $project: { _id: 0, city: "$_id", averageBasket: 1 } }
];

db.retail_orders.aggregate(monthWiseSales).forEach(print);
db.retail_orders.aggregate(topProducts).forEach(print);
db.retail_orders.aggregate(averageBasketByCity).forEach(print);
