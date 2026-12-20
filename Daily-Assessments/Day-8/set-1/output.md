# Bank Funds Transfer - Expected Output

## Deliberate failure after source debit

| account_id | starting_balance | balance_after_rollback | rollback_check |
|---:|---:|---:|---|
| 101 | 5000.00 | 5000.00 | UNCHANGED |
| 102 | 2500.00 | 2500.00 | UNCHANGED |

## Fee posting failure after a successful transfer

| account_id | balance_after_transfer |
|---:|---:|
| 101 | 4500.00 |
| 102 | 3000.00 |

Transfer ledger rows remain: 1 debit and 1 credit. Fee ledger rows: 0.

## December statement after running `transfer.sql`

| account_id | row_number | transaction_id | transaction_date | transaction_type | amount | previous_balance | balance_after |
|---:|---:|---:|---|---|---:|---:|---:|
| 101 | 2 | 2 | 2026-12-02 | Purchase | -200.00 | 5000.00 | 4800.00 |
| 101 | 3 | 3 | 2026-12-05 | Deposit | 200.00 | 4800.00 | 5000.00 |
| 101 | 4 | 5 | 2026-12-20 | Transfer Debit | -500.00 | 5000.00 | 4500.00 |
| 102 | 2 | 6 | 2026-12-20 | Transfer Credit | 500.00 | 2500.00 | 3000.00 |
