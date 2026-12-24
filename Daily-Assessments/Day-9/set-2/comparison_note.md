# Cursor versus Set-Based

The cursor changes policies with a zero premium one policy at a time and writes a log row for each update. The set-based version inserts all log rows and updates all matching policies in one pair of statements.

Set-based updates are preferred for insurance renewal and lapse processing because they handle many policies efficiently. Cursors are mainly useful for row-by-row workflow logic that cannot easily be expressed as a set.
