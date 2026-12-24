# Trigger Limits

The five-account update is one statement. Since one savings balance would be negative, `THROW` rejects the entire statement and all five balances stay unchanged.

SQL Server triggers are set-based and run inside the transaction that caused them. For example, if an account-transaction trigger updates `Account`, an account trigger can run as a nested trigger. If that trigger then changes `AccountTransaction`, the first trigger can run again and create a loop.

Check `TRIGGER_NESTLEVEL()` in a trigger that must stop re-entry, or avoid trigger writes that modify tables in the same trigger chain. A level guard should only be used when skipping a nested execution cannot lose required work.

The database `RECURSIVE_TRIGGERS` option controls direct recursion. Turning it off prevents a trigger from directly calling itself; nested triggers on other tables can still run. The audit table rejects updates and deletes, but privileged users can still disable triggers or change permissions.

MongoDB change streams require a replica set or sharded cluster. They deliver changes to a client process, unlike SQL Server triggers which run synchronously in the database transaction.
