def busiest_window(requests_per_minute, window_hours=3):
    if len(requests_per_minute) < window_hours:
        raise ValueError("not enough hourly values for the requested window")

    current_total = sum(requests_per_minute[:window_hours])
    best_total = current_total
    best_start = 0
    for end in range(window_hours, len(requests_per_minute)):
        current_total += requests_per_minute[end]
        current_total -= requests_per_minute[end - window_hours]
        if current_total > best_total:
            best_total = current_total
            best_start = end - window_hours + 1
    return best_start, best_total


if __name__ == "__main__":
    requests = [
        120, 110, 100, 95, 90, 105, 130, 150,
        180, 210, 230, 250, 190, 160, 140, 135,
        125, 115, 100, 95, 90, 85, 80, 75,
    ]
    start_hour, total = busiest_window(requests)
    print("Hourly requests:", requests)
    print(
        "Busiest 3-hour window: {:02d}:00-{:02d}:00; total={}, "
        "average={:.1f} requests/hour".format(
            start_hour, start_hour + 3, total, total / 3
        )
    )
    print("Time O(24), space O(1); each slide adds one hour and removes one.")
