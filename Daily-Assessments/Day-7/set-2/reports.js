const loansWithCustomers = [
    {
        $lookup: {
            from: "loan_customers",
            localField: "customerId",
            foreignField: "_id",
            as: "customer"
        }
    },
    { $unwind: "$customer" },
    {
        $project: {
            _id: 1,
            loanAmount: 1,
            branchId: 1,
            customerName: "$customer.customerName"
        }
    },
    { $sort: { _id: 1 } }
];

const loansWithRepaymentTotals = [
    {
        $lookup: {
            from: "loan_repayments",
            localField: "_id",
            foreignField: "loanId",
            as: "repayments"
        }
    },
    {
        $set: {
            repaymentCount: { $size: "$repayments" },
            repaidAmount: { $sum: "$repayments.amount" }
        }
    },
    {
        $project: {
            _id: 1,
            customerId: 1,
            repaymentCount: 1,
            repaidAmount: 1
        }
    },
    { $sort: { _id: 1 } }
];

const loansWithLastRepayment = [
    {
        $lookup: {
            from: "loan_repayments",
            let: { currentLoanId: "$_id" },
            pipeline: [
                { $match: { $expr: { $eq: ["$loanId", "$$currentLoanId"] } } },
                { $sort: { paidAt: -1 } },
                { $limit: 1 },
                { $project: { _id: 0, paidAt: 1, amount: 1 } }
            ],
            as: "lastRepayment"
        }
    },
    {
        $project: {
            _id: 1,
            customerId: 1,
            lastRepaymentDate: {
                $ifNull: [{ $first: "$lastRepayment.paidAt" }, null]
            },
            lastRepaymentAmount: {
                $ifNull: [{ $first: "$lastRepayment.amount" }, null]
            }
        }
    },
    { $sort: { _id: 1 } }
];

db.loans.aggregate(loansWithCustomers).forEach(print);
db.loans.aggregate(loansWithRepaymentTotals).forEach(print);
db.loans.aggregate(loansWithLastRepayment).forEach(print);
