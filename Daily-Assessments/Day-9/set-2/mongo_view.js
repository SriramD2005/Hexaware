use insurance_premium;

db.communications.insertMany([
    { customerId: 1, type: "Email", complaintStatus: "UNRESOLVED", message: "Premium not updated" },
    { customerId: 2, type: "Call", complaintStatus: "RESOLVED", message: "Renewal completed" },
    { customerId: 3, type: "Email", complaintStatus: "UNRESOLVED", message: "Policy status unclear" }
]);

db.createView(
    "unresolved_complaints",
    "communications",
    [
        { $match: { complaintStatus: "UNRESOLVED" } },
        {
            $project: {
                _id: 0,
                customerId: 1,
                type: 1,
                message: 1
            }
        }
    ]
);

db.unresolved_complaints.find();
