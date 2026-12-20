# Day 2, Set 3 - Logistics Network and Delivery Windows

Run each example with `python task1.py` through `python task5.py`.
Task 3 prints the 10-hub adjacency list used for routing.

| Task | Choice | Reason |
|---|---|---|
| 1 | BST | Insert/search by hub code; height shows why sorted insert order degenerates. |
| 2 | Hash map plus set | Map tracking numbers for direct lookup; `(tracking, hub)` keys flag repeat scans at that hub. |
| 3 | Adjacency list, BFS, DFS | BFS gives a fewest-edge route; DFS visits every hub reachable from the depot. |
| 4 | Fixed-size sliding window | Reuses the total while comparing every consecutive four-hour average. |
| 5 | Tokenization plus two pointers | Compare hub-code tokens from both ends, ignoring case and non-alphanumeric separators. |

Expected costs: BST operations average O(log n), worst O(n); parcel indexing
O(p+s) expected; graph traversals O(V+E); sliding window O(n); palindrome
check O(h) after tokenization (h route codes).
