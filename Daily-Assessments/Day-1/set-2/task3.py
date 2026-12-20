from datetime import datetime, timedelta


def find_duplicate_postings(transactions, window_seconds=60):
    """Return pairs of same-key transactions posted within the time window."""
    grouped = {}
    for transaction in transactions:
        transaction_id, account, amount, merchant, timestamp = transaction
        key = (account, amount, merchant)
        grouped.setdefault(key, []).append((timestamp, transaction_id))

    duplicates = []
    for key, postings in grouped.items():
        postings.sort(key=lambda posting: posting[0])
        for previous, current in zip(postings, postings[1:]):
            elapsed = (current[0] - previous[0]).total_seconds()
            if elapsed <= window_seconds:
                duplicates.append(
                    (key, previous[1], current[1], int(elapsed))
                )

    return duplicates


if __name__ == "__main__":
    start = datetime(2026, 12, 18, 10, 0, 0)
    sample_transactions = [
        (1003, 2001, 1250.00, "Cafe", start + timedelta(seconds=105)),
        (1001, 2001, 1250.00, "Cafe", start),
        (1002, 2001, 1250.00, "Cafe", start + timedelta(seconds=45)),
        (1004, 2001, 1250.00, "Market", start + timedelta(seconds=20)),
        (1005, 2002, 1250.00, "Cafe", start + timedelta(seconds=30)),
    ]

    duplicates = find_duplicate_postings(sample_transactions)
    print("Duplicate postings (same account, amount, merchant; <= 60 seconds):")
    for key, previous_id, current_id, seconds_apart in duplicates:
        print(
            f"IDs {previous_id} and {current_id}: key={key}, "
            f"{seconds_apart} seconds apart"
        )

    print("\nComplexity (n transactions; k_i is each matching group's size):")
    print("Assuming expected O(1) hash-map operations:")
    print("Best:    time O(n), space O(n)")
    print("Average: time O(n + sum(k_i log k_i)), space O(n)")
    print("Worst:   time O(n log n), space O(n)")
    print(
        "A hash map groups only postings with matching fields; sorting each "
        "group by timestamp makes the 60-second comparison reliable."
    )
