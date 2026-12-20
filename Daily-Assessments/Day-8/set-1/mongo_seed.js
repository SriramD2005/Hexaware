db.bank_accounts.insertMany([
    { _id: 101, accountName: "Asha Rao", balance: 5000, status: "ACTIVE" },
    { _id: 102, accountName: "Ben Das", balance: 2500, status: "ACTIVE" },
    { _id: 103, accountName: "Cia Sen", balance: 1000, status: "FROZEN" }
]);

db.bank_transfers.insertMany([
    { _id: "seed-transfer-1", fromAccount: 101, toAccount: 102, amount: 100, createdAt: ISODate("2026-12-01T10:00:00Z") }
]);
