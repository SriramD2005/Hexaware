# Set 3 - Hospital Appointment Desk

All records are synthetic. Run scripts from this folder with `python task1.py`
through `python task5.py`; `hospital_data.py` supplies repeatable test data.
`sorting_trace.md` contains the typed selection-sort trace for task 2.

## Complexity and choices

| Task | Approach / data structure | Time | Auxiliary space |
|---|---|---|---|
| 1 | Linear scan vs binary search on patient ID | Linear: best O(1), average/worst O(n); binary: best O(1), average/worst O(log n) | O(1) per lookup |
| 2 | Selection sort vs quick sort by urgency, then arrival | Selection: O(n^2); quick sort: average O(n log n), worst O(n^2) | Selection O(1); quick-sort stack average O(log n), worst O(n) |
| 3 | Hash map keyed by `(patient_id, slot_start)` | Expected O(n); worst O(n^2) under hash collisions | O(n) |
| 4 | Linked-node queue and stack | O(1) per enqueue/dequeue/push/pop | O(n) stored nodes |
| 5 | Weighted-interval-style DP recurrence for appointment count; compare earliest-finish greedy | O(n log n), including sort and predecessor searches | O(n) |

For task 5, appointments are unweighted and the objective is maximum count,
so earliest-finish greedy is also optimal even when appointment durations
differ. The DP solution independently computes and reconstructs an optimum.
