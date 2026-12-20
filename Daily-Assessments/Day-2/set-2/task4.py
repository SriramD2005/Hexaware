def longest_run_over_threshold(daily_claim_counts, threshold=100):
    left = 0
    best_start = None
    best_length = 0

    for right, count in enumerate(daily_claim_counts):
        if count <= threshold:
            left = right + 1
        else:
            length = right - left + 1
            if length > best_length:
                best_start = left
                best_length = length

    if best_start is None:
        return None
    return best_start, best_length


if __name__ == "__main__":
    daily_claims = [85, 110, 125, 99, 130, 145, 160, 90, 102, 120, 80]
    run = longest_run_over_threshold(daily_claims)
    print("Daily claim counts:", daily_claims)
    print("Empty input:", longest_run_over_threshold([]))
    if run is None:
        print("No day exceeded the threshold.")
    else:
        start, length = run
        print(
            "Longest run above 100: day {} through day {} ({} days)".format(
                start + 1, start + length, length
            )
        )
    print("Time O(n), space O(1): advance the window and reset at each low day.")
