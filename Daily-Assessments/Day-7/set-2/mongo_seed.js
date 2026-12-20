db.loan_customers.insertMany([
    { _id: 1, customerName: "Asha Rao" },
    { _id: 2, customerName: "Ben Das" },
    { _id: 3, customerName: "Cia Sen" },
    { _id: 4, customerName: "Dev Roy" },
    { _id: 5, customerName: "Ena Paul" }
]);

db.loan_repayments.insertMany([
    { _id: 1, loanId: 1001, paidAt: ISODate("2026-11-15T00:00:00Z"), amount: 5000 },
    { _id: 2, loanId: 1001, paidAt: ISODate("2026-12-10T00:00:00Z"), amount: 5000 },
    { _id: 3, loanId: 1002, paidAt: ISODate("2026-09-01T00:00:00Z"), amount: 2000 },
    { _id: 4, loanId: 1004, paidAt: ISODate("2026-12-01T00:00:00Z"), amount: 8000 },
    { _id: 5, loanId: 1005, paidAt: ISODate("2026-07-01T00:00:00Z"), amount: 1500 }
]);

db.loans.insertMany([
    { _id: 1001, customerId: 1, branchId: 1, loanAmount: 100000, installmentsOverdue: 4 },
    { _id: 1002, customerId: 2, branchId: 1, loanAmount: 50000, installmentsOverdue: 0 },
    { _id: 1003, customerId: 1, branchId: 2, loanAmount: 80000, installmentsOverdue: 2 },
    { _id: 1004, customerId: 3, branchId: 2, loanAmount: 120000, installmentsOverdue: 5 },
    { _id: 1005, customerId: 4, branchId: 1, loanAmount: 30000, installmentsOverdue: 1 }
]);
