# Day 2, Set 2 - Insurance Claims Processing

Run each example with `python task1.py` through `python task5.py`.
Task 1 and task 2 include empty-input and duplicate cases; task 4 and task 5
also demonstrate empty inputs.

| Task | Approach | Time | Space |
|---|---|---|---|
| 1 | BST insert/search/traversals | Average O(log n), worst O(n) per search/insert; traversals O(n) | O(n), plus traversal output |
| 2 | Normalized tuple keys in a dictionary | Expected O(n) for all claims; worst O(n^2) under collisions | O(n) |
| 3 | BFS shortest path; DFS cycle detection | O(V+E) | O(V) |
| 4 | Sliding window over consecutive qualifying days | O(n) | O(1) |
| 5 | Two-pointer merge of sorted lists | O(m+n) | O(m+n) for the returned list |

The claim-key normalization removes whitespace and ignores letter case before
hashing. Python dictionaries handle hash collisions by checking key equality.
Inorder BST traversal is the traversal that emits claim IDs in sorted order.
