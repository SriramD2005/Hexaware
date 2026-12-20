import random
from time import perf_counter

from hospital_data import generate_patients


def linear_search(patients, target_id):
    for patient in patients:
        if patient[0] == target_id:
            return patient
    return None


def binary_search(sorted_patients, target_id):
    low = 0
    high = len(sorted_patients) - 1

    while low <= high:
        middle = (low + high) // 2
        patient = sorted_patients[middle]
        if patient[0] == target_id:
            return patient
        if patient[0] < target_id:
            low = middle + 1
        else:
            high = middle - 1
    return None


if __name__ == "__main__":
    patients = generate_patients(20_000)
    sorted_patients = sorted(patients, key=lambda patient: patient[0])

    rng = random.Random(44)
    targets = [patient[0] for patient in rng.choices(patients, k=1_000)]

    start = perf_counter()
    linear_results = [linear_search(patients, target) for target in targets]
    linear_seconds = perf_counter() - start

    start = perf_counter()
    binary_results = [
        binary_search(sorted_patients, target) for target in targets
    ]
    binary_seconds = perf_counter() - start

    assert linear_results == binary_results
    print("Patient records:", len(patients))
    print("Look-ups:", len(targets))
    print("Linear search: {:.6f} seconds".format(linear_seconds))
    print("Binary search: {:.6f} seconds".format(binary_seconds))
    if binary_seconds:
        print("Measured speed-up: {:.2f}x".format(linear_seconds / binary_seconds))
    print(
        "Binary search needs patient IDs in sorted order. Its O(log n) "
        "look-up beats linear O(n); sorting/setup time is not included."
    )
    print("Complexity: linear best O(1), average/worst O(n); binary best O(1),")
    print("average/worst O(log n); both use O(1) auxiliary search space.")
