def divide_and_conquer_min_max(values, left, right):
    """Return (minimum, maximum, comparisons) for the inclusive range."""
    if not values:
        raise ValueError("transaction amounts cannot be empty")

    if left == right:
        return values[left], values[left], 0

    if right == left + 1:
        comparisons = 1
        if values[left] < values[right]:
            return values[left], values[right], comparisons
        return values[right], values[left], comparisons

    middle = (left + right) // 2
    left_min, left_max, left_comparisons = divide_and_conquer_min_max(
        values, left, middle
    )
    right_min, right_max, right_comparisons = divide_and_conquer_min_max(
        values, middle + 1, right
    )

    comparisons = left_comparisons + right_comparisons + 2
    minimum = left_min if left_min < right_min else right_min
    maximum = left_max if left_max > right_max else right_max
    return minimum, maximum, comparisons


def brute_force_min_max(values):
    if not values:
        raise ValueError("transaction amounts cannot be empty")

    minimum = maximum = values[0]
    comparisons = 0
    for amount in values[1:]:
        comparisons += 1
        if amount < minimum:
            minimum = amount

        comparisons += 1
        if amount > maximum:
            maximum = amount

    return minimum, maximum, comparisons


if __name__ == "__main__":
    # Amounts from a small sample of one day's transaction file.
    amounts = [1250.00, 99.50, 7800.25, 420.00, 9999.99, 15.75, 850.00]

    divide_result = divide_and_conquer_min_max(amounts, 0, len(amounts) - 1)
    brute_result = brute_force_min_max(amounts)

    print("Transaction amounts:", amounts)
    print(
        "Divide and conquer: min={}, max={}, comparisons={}".format(
            divide_result[0], divide_result[1], divide_result[2]
        )
    )
    print(
        "Brute-force scan:   min={}, max={}, comparisons={}".format(
            brute_result[0], brute_result[1], brute_result[2]
        )
    )

    print("\nComplexity (n amounts):")
    print("Divide and conquer: best/average/worst O(n); space O(log n)")
    print("Brute-force scan:   best/average/worst O(n); space O(1)")
    print(
        "Both inspect all amounts asymptotically; divide and conquer uses "
        "recursive halves, while the scan needs less auxiliary space."
    )
