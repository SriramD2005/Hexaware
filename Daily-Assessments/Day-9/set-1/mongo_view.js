use retail_fulfilment;

db.orders.insertMany([
    { orderId: "ORD-1001", customerId: 1, status: "PENDING", total: 206 },
    { orderId: "ORD-1002", customerId: 2, status: "PENDING", total: 180 },
    { orderId: "ORD-1003", customerId: 3, status: "COMPLETED", total: 84 }
]);

db.createView(
    "order_status_counts",
    "orders",
    [
        {
            $group: {
                _id: "$status",
                order_count: { $sum: 1 },
                total_value: { $sum: "$total" }
            }
        },
        { $sort: { _id: 1 } }
    ]
);

db.order_status_counts.find();
