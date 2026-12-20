from hospital_data import format_time, generate_appointments


def find_double_bookings(appointments):
    """Find repeated (patient ID, slot start) keys using a hash map."""
    first_appointment_by_slot = {}
    duplicates = []

    for appointment in appointments:
        appointment_id, patient_id, _, slot_start, _, _ = appointment
        key = (patient_id, slot_start)
        if key in first_appointment_by_slot:
            duplicates.append(
                (first_appointment_by_slot[key], appointment_id, key)
            )
        else:
            first_appointment_by_slot[key] = appointment_id

    return duplicates


if __name__ == "__main__":
    appointments = generate_appointments(20_000, patient_count=20_000)

    # Add a guaranteed duplicate so the sample always demonstrates the alert.
    original = appointments[0]
    appointments.append(
        (
            len(appointments) + 1,
            original[1],
            original[2],
            original[3],
            original[4],
            original[5],
        )
    )

    duplicates = find_double_bookings(appointments)
    print("Appointments checked:", len(appointments))
    print("Double-booked patient/slot keys found:", len(duplicates))
    for first_id, repeated_id, (patient_id, slot_start) in duplicates[:5]:
        print(
            "Alert: appointments {} and {} book patient {} at {}".format(
                first_id, repeated_id, patient_id, format_time(slot_start)
            )
        )

    print("\nComplexity (n bookings):")
    print("Hash map: best/average O(n), worst O(n^2) with hash collisions")
    print("Space: O(n)")
    print(
        "A set/map provides expected constant-time key checks. A pairwise "
        "list scan takes O(n^2): at 20,000 bookings it may compare about "
        "200 million pairs."
    )
