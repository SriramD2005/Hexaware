use telecom_balance;

db.notification_log.insertMany([
    { subscriberId: 1, message: "Low balance", read: false },
    { subscriberId: 1, message: "Recharge soon", read: true },
    { subscriberId: 2, message: "Low balance", read: false },
    { subscriberId: 4, message: "Low balance", read: false }
]);

db.createView(
    "unread_notification_count",
    "notification_log",
    [
        { $match: { read: false } },
        {
            $group: {
                _id: "$subscriberId",
                unread_count: { $sum: 1 }
            }
        },
        { $sort: { _id: 1 } }
    ]
);

db.unread_notification_count.find();
