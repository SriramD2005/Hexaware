# Cursor versus Set-Based

The cursor reads one pending order at a time and inserts a follow-up for that order. The set-based statement reads all matching orders in one operation and inserts all follow-up rows with one `INSERT...SELECT`.

Set-based SQL is normally faster because SQL Server processes the rows as a set, reduces context switching, and can optimize one statement. A cursor is useful when operations must be performed one row at a time, but it is usually slower for bulk updates and inserts.

A MongoDB view is a stored aggregation pipeline over a collection. It is read-only and recalculates results when queried. A SQL Server view is a stored query on tables and can also expose selected columns or be updatable when the view design allows it.
