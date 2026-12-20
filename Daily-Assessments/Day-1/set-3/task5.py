from bisect import bisect_right


def max_appointments_dynamic_programming(appointments):
    """Return a maximum-cardinality compatible schedule and its size.

    Each item is (appointment_id, start_minute, end_minute).
    """
    ordered = sorted(appointments, key=lambda item: (item[2], item[1]))
    end_times = [appointment[2] for appointment in ordered]
    predecessors = []

    for index, appointment in enumerate(ordered):
        predecessor = bisect_right(
            end_times, appointment[1], 0, index
        ) - 1
        predecessors.append(predecessor)

    # dp[i] is the best count using the first i end-time-sorted appointments.
    dp = [0] * (len(ordered) + 1)
    for index, appointment in enumerate(ordered):
        include = 1 + dp[predecessors[index] + 1]
        exclude = dp[index]
        dp[index + 1] = max(include, exclude)

    chosen = []
    index = len(ordered)
    while index > 0:
        appointment = ordered[index - 1]
        predecessor = predecessors[index - 1]
        include = 1 + dp[predecessor + 1]
        if include > dp[index - 1]:
            chosen.append(appointment)
            index = predecessor + 1
        else:
            index -= 1

    chosen.reverse()
    return chosen, dp[-1]


def max_appointments_greedy(appointments):
    """Choose compatible appointments by earliest finishing time."""
    ordered = sorted(appointments, key=lambda item: (item[2], item[1]))
    chosen = []
    last_end = None

    for appointment in ordered:
        if last_end is None or appointment[1] >= last_end:
            chosen.append(appointment)
            last_end = appointment[2]
    return chosen


def format_time(minutes):
    return "{:02d}:{:02d}".format(minutes // 60, minutes % 60)


if __name__ == "__main__":
    # Different appointment durations; touching endpoints do not overlap.
    appointments = [
        ("A", 9 * 60, 10 * 60 + 30),
        ("B", 9 * 60, 9 * 60 + 30),
        ("C", 9 * 60 + 30, 11 * 60),
        ("D", 10 * 60 + 30, 11 * 60 + 30),
        ("E", 11 * 60, 12 * 60),
        ("F", 12 * 60, 13 * 60 + 30),
    ]

    dp_schedule, dp_count = max_appointments_dynamic_programming(appointments)
    greedy_schedule = max_appointments_greedy(appointments)

    print("Appointments (ID, start, end):")
    for appointment_id, start, end in appointments:
        print(appointment_id, format_time(start), format_time(end))

    print("\nDynamic programming maximum:", dp_count)
    print(
        "DP schedule:",
        [appointment[0] for appointment in dp_schedule],
    )
    print("Greedy earliest-finish maximum:", len(greedy_schedule))
    print(
        "Greedy schedule:",
        [appointment[0] for appointment in greedy_schedule],
    )
    assert dp_count == len(greedy_schedule)

    print("\nComplexity (n appointments):")
    print("DP: O(n log n) time, O(n) space")
    print("Greedy: O(n log n) time including sort, O(n) space")
    print(
        "For maximizing the count of unweighted non-overlapping appointments, "
        "earliest-finish greedy is also optimal; DP computes the same optimum "
        "through include/exclude choices."
    )
