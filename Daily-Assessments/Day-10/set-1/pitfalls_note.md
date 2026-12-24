# Trigger Pitfalls

Triggers can hide business logic from application developers, making changes and troubleshooting harder. Triggers can also cause cascading work when one trigger modifies another table that has its own trigger.

Application code is often better for a price workflow that needs user confirmation, authorization checks, or an explanation before accepting a change.

The validation trigger uses a low-severity message so the rejection log can commit. A terminating error raised inside a trigger would roll back the statement and the rejection log together.

The audit table rejects updates and deletes, but database owners can still disable triggers or change permissions. Restrict administrative access for stronger protection.

MongoDB change streams require a replica set or sharded cluster. They let an application consume database changes asynchronously; a SQL Server trigger runs synchronously as part of the transaction.
