import random


def generate_patients(count=20_000):
    """Create shuffled synthetic (patient_id, name) records."""
    if count <= 0:
        raise ValueError("count must be positive")

    patients = [
        (100_000 + index, "Synthetic Patient {:05d}".format(index + 1))
        for index in range(count)
    ]
    random.Random(42).shuffle(patients)
    return patients


def generate_appointments(count=300, patient_count=20_000):
    """Create (appointment_id, patient_id, doctor_id, slot, urgency, arrival)."""
    if count < 0:
        raise ValueError("count cannot be negative")
    if patient_count <= 0:
        raise ValueError("patient_count must be positive")

    rng = random.Random(43)
    appointments = []
    for index in range(count):
        slot_start = 8 * 60 + rng.randrange(36) * 15
        appointments.append(
            (
                index + 1,
                100_000 + rng.randrange(patient_count),
                "DOC-{:02d}".format(rng.randrange(1, 11)),
                slot_start,
                rng.randrange(1, 6),
                slot_start + rng.randrange(0, 30),
            )
        )
    return appointments


def format_time(minutes):
    return "{:02d}:{:02d}".format(minutes // 60, minutes % 60)
