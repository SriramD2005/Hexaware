from retail_bank_data import generate_transactions
import random

txns = generate_transactions()

# Sort by transaction ID
txns_sorted = sorted(txns, key=lambda txn: txn[0])


def binary_search(txns, target):
    low = 0
    high = len(txns) - 1
    comparisons = 0

    while low <= high:
        mid = (low + high) // 2

        comparisons += 1
        if txns[mid][0] == target:
            return txns[mid], comparisons

        comparisons += 1
        if txns[mid][0] < target:
            low = mid + 1
        else:
            high = mid - 1

    return None, comparisons


def linear_search(txns, target):
    comparisons = 0

    for txn in txns:
        comparisons += 1
        if txn[0] == target:
            return txn, comparisons

    return None, comparisons


# Get transaction IDs
n = len(txns_sorted)
first_id = txns_sorted[0][0]
middle_id = txns_sorted[n // 2][0]
last_id = txns_sorted[-1][0]

# BEST CASE
_, linear_best = linear_search(txns_sorted, first_id)
_, binary_best = binary_search(txns_sorted, middle_id)

# AVERAGE CASE: Sample 500 existing transaction IDs
random.seed(42)
sample_ids = random.sample([txn[0] for txn in txns_sorted], 500)

linear_total = 0
binary_total = 0

for target in sample_ids:
    _, lc = linear_search(txns_sorted, target)
    _, bc = binary_search(txns_sorted, target)

    linear_total += lc
    binary_total += bc

linear_avg = linear_total / len(sample_ids)
binary_avg = binary_total / len(sample_ids)

# WORST CASE
_, linear_worst = linear_search(txns_sorted, last_id)

# Find maximum binary comparisons among all existing IDs
binary_worst = max(
    binary_search(txns_sorted, txn[0])[1]
    for txn in txns_sorted
)

# RESULTS
print("Number of transactions:", n)

print("\n------ BEST CASE ------")
print("Linear Search:", linear_best)
print("Binary Search:", binary_best)

print("\n------ AVERAGE CASE ------")
print("Linear Search:", linear_avg)
print("Binary Search:", binary_avg)

print("\n------ WORST CASE ------")
print("Linear Search:", linear_worst)
print("Binary Search:", binary_worst)