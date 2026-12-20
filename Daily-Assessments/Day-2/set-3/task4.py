def highest_average_window(hourly_counts, window_hours=4):
    if window_hours <= 0:
        raise ValueError("window_hours must be positive")
    if len(hourly_counts) < window_hours:
        raise ValueError("not enough hourly values for the requested window")

    window_total = sum(hourly_counts[:window_hours])
    best_total = window_total
    best_start = 0
    for end in range(window_hours, len(hourly_counts)):
        window_total += hourly_counts[end] - hourly_counts[end - window_hours]
        if window_total > best_total:
            best_total = window_total
            best_start = end - window_hours + 1
    return best_start, best_total / window_hours


if __name__ == "__main__":
    parcel_counts = [
        12, 14, 18, 22, 30, 45, 50, 48, 42, 38, 35, 40,
        55, 62, 70, 80, 75, 64, 58, 46, 34, 28, 20, 16,
    ]
    start_hour, average = highest_average_window(parcel_counts)
    print("Hourly parcel counts:", parcel_counts)
    print(
        "Highest-average 4-hour window: {:02d}:00-{:02d}:00, "
        "average={:.2f} parcels/hour".format(
            start_hour, start_hour + 4, average
        )
    )
    print("Time O(n), space O(1); slide by one hour at a time.")
