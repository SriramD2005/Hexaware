# Bank Funds Transfer - Isolation

| Isolation | Session B while Session A holds an update lock |
|---|---|
| READ COMMITTED | A reader waits for A to commit, then reads the committed balance. Shared read locks are normally released after the statement. |
| SNAPSHOT | B reads the last committed row version from B's transaction start without waiting. A conflicting write can fail with an update conflict. |

Enable snapshot once:

```sql
ALTER DATABASE BankFundsDB SET ALLOW_SNAPSHOT_ISOLATION ON;
```

Session A:

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
BEGIN TRANSACTION;
UPDATE Account SET balance = balance - 100 WHERE account_id = 101;
WAITFOR DELAY '00:00:10';
COMMIT;
```

Run Session B during the wait at READ COMMITTED:

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
BEGIN TRANSACTION;
SELECT balance FROM Account WHERE account_id = 101;
COMMIT;
```

Repeat in a new transaction at SNAPSHOT:

```sql
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
BEGIN TRANSACTION;
SELECT balance FROM Account WHERE account_id = 101;
COMMIT;
```

MongoDB's multi-document transaction updates both account documents and inserts the transfer record in one commit. It requires a replica set or sharded cluster and adds coordination, transaction state, and replication/write-concern overhead; use it when the operation must be atomic across documents.
