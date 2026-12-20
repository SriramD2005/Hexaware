const session = db.getMongo().startSession();
const bankDb = session.getDatabase("BankFundsMongo");

const fromAccount = 101;
const toAccount = 102;
const amount = 500;
const transferId = new ObjectId();

try {
    session.withTransaction(() => {
        if (fromAccount === toAccount || amount <= 0) {
            throw new Error("Invalid transfer request");
        }

        const debit = bankDb.bank_accounts.findOneAndUpdate(
            {
                _id: fromAccount,
                status: "ACTIVE",
                balance: { $gte: amount }
            },
            { $inc: { balance: -amount } },
            { returnDocument: "after" }
        );
        if (debit === null) {
            throw new Error("Source account is missing, inactive, or has insufficient funds");
        }

        const credit = bankDb.bank_accounts.findOneAndUpdate(
            { _id: toAccount, status: "ACTIVE" },
            { $inc: { balance: amount } },
            { returnDocument: "after" }
        );
        if (credit === null) {
            throw new Error("Destination account is missing or inactive");
        }

        bankDb.bank_transfers.insertOne({
            _id: transferId,
            fromAccount,
            toAccount,
            amount,
            createdAt: new Date()
        });
    }, {
        readConcern: { level: "snapshot" },
        writeConcern: { w: "majority" },
        readPreference: "primary"
    });

    print("Transfer committed: " + transferId);
} finally {
    session.endSession();
}
