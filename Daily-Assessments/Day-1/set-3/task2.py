from time import perf_counter

from hospital_data import format_time, generate_appointments


def appointment_key(appointment):
    # Lower urgency numbers are treated as higher urgency.
    return appointment[4], appointment[5]


def selection_sort(appointments):
    swaps = 0
    for index in range(len(appointments) - 1):
        smallest = index
        for candidate in range(index + 1, len(appointments)):
            if appointment_key(appointments[candidate]) < appointment_key(
                appointments[smallest]
            ):
                smallest = candidate
        if smallest != index:
            appointments[index], appointments[smallest] = (
                appointments[smallest],
                appointments[index],
            )
            swaps += 1
    return swaps


def quick_sort(appointments):
    swaps = [0]

    def partition(low, high):
        pivot_key = appointment_key(appointments[high])
        boundary = low
        for current in range(low, high):
            if appointment_key(appointments[current]) <= pivot_key:
                if boundary != current:
                    appointments[boundary], appointments[current] = (
                        appointments[current],
                        appointments[boundary],
                    )
                    swaps[0] += 1
                boundary += 1
        if boundary != high:
            appointments[boundary], appointments[high] = (
                appointments[high],
                appointments[boundary],
            )
            swaps[0] += 1
        return boundary

    def sort_range(low, high):
        if low < high:
            pivot_index = partition(low, high)
            sort_range(low, pivot_index - 1)
            sort_range(pivot_index + 1, high)

    sort_range(0, len(appointments) - 1)
    return swaps[0]


if __name__ == "__main__":
    source = generate_appointments(300)
    selection_data = source.copy()
    quick_data = source.copy()

    start = perf_counter()
    selection_swaps = selection_sort(selection_data)
    selection_seconds = perf_counter() - start

    start = perf_counter()
    quick_swaps = quick_sort(quick_data)
    quick_seconds = perf_counter() - start

    selection_keys = [appointment_key(item) for item in selection_data]
    quick_keys = [appointment_key(item) for item in quick_data]
    assert selection_keys == quick_keys == sorted(selection_keys)
    print("Sort key: urgency ascending, then arrival time ascending")
    print("Appointments sorted:", len(source))
    print(
        "Selection sort: {} swaps, {:.6f} seconds".format(
            selection_swaps, selection_seconds
        )
    )
    print(
        "Quick sort:      {} swaps, {:.6f} seconds".format(
            quick_swaps, quick_seconds
        )
    )
    print("First five (ID, urgency, arrival):")
    for appointment in selection_data[:5]:
        print(
            appointment[0],
            appointment[4],
            format_time(appointment[5]),
        )

    print("\nComplexity (n appointments):")
    print("Selection sort: best/average/worst O(n^2), space O(1)")
    print("Quick sort: best/average O(n log n), worst O(n^2)")
    print("Quick-sort stack space: average O(log n), worst O(n).")
