# Task 2: typed selection-sort trace

Sort key: `(urgency, arrival time)`, ascending. A smaller urgency number is
treated as higher priority. The selection sort scans the unsorted suffix for
its smallest key and swaps it into the next position.

Test records are shown as `ID (urgency, arrival)`:

```text
Start:  A (2, 09:00)   B (1, 09:30)   C (1, 08:45)   D (3, 08:00)

Pass 1: smallest is C (1, 08:45); swap A and C
        C (1, 08:45)   B (1, 09:30)   A (2, 09:00)   D (3, 08:00)

Pass 2: smallest in remaining suffix is B; it is already in place
        C (1, 08:45)   B (1, 09:30)   A (2, 09:00)   D (3, 08:00)

Pass 3: smallest in remaining suffix is A; it is already in place
        C (1, 08:45)   B (1, 09:30)   A (2, 09:00)   D (3, 08:00)
```

Final order: C, B, A, D. The two urgency-1 appointments are ordered by
arrival time.
