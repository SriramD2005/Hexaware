# Day 2, Set 1 - E-Commerce Catalogue and Traffic Analysis

Run each example from this folder with `python task1.py` through `python
task5.py`. Each script includes deterministic test data and prints its results.

| Problem | Data structure / pattern | Reason |
|---|---|---|
| Category browsing | Binary search tree | Inorder traversal yields categories in sorted order; search follows one branch per level. |
| SKU look-up | Chained hash table and built-in dictionary | Chaining stores colliding keys in a bucket; dictionary timing compares the same 100,000 look-ups. |
| Service deployment | Directed graph, BFS topological sort, DFS cycle detection | Dependencies determine a valid deployment order; a back edge identifies a cycle. |
| Peak traffic | Fixed-size sliding window | Reuses the previous three-hour sum instead of summing every window again. |
| Gift-card pairs | Two pointers | Sorted values allow one pointer to move per comparison, avoiding nested scans. |
