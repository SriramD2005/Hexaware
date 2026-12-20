from retail_bank_data import generate_transactions
import random

txns = generate_transactions()
#txn_id, account, amount, merchant, timestamp

def insertion_sort(txns): # O(n^2)
    for i in range(len(txns)):
        curr = txns[i]
        j = i - 1
        while (j >= 0 and txns[j][-1] > curr[-1]):
            txns[j + 1] = txns[j]
            j -= 1
        txns[j + 1] = curr

def merge_sort(txns):
    if (len(txns) <= 1): return txns
    start, end = 0, len(txns)
    mid = (start + end) // 2
    left = merge_sort(txns[:mid])
    right = merge_sort(txns[mid:])
    res = []
    i, j = 0, 0
    while (i < len(left) and j < len(right)):
        if (left[i][-1] <= right[j][-1]):
            res.append(left[i])
            i += 1
        else:
            res.append(right[j])
            j += 1
    res.extend(left[i:])
    res.extend(right[j:])
    return res

print(merge_sort(txns[:30]))

print("\n"*4)

for_ins = txns[:30]
insertion_sort(for_ins)
print(for_ins)