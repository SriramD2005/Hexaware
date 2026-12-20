def normalize(value):
    return "".join(value.split()).casefold()


def find_duplicate_claims(claims):
    """Claims are (claim_id, policy_number, incident_date)."""
    first_claim_by_key = {}
    duplicates = []
    for claim_id, policy_number, incident_date in claims:
        key = normalize(policy_number), normalize(incident_date)
        if key in first_claim_by_key:
            duplicates.append((first_claim_by_key[key], claim_id, key))
        else:
            first_claim_by_key[key] = claim_id
    return duplicates


if __name__ == "__main__":
    claims = [
        ("C-100", "AB 123", "2026-05-04"),
        ("C-101", "XY 456", "2026-05-04"),
        ("C-102", "ab123", " 2026-05-04 "),
        ("C-103", "AB123", "2026-05-05"),
    ]
    duplicates = find_duplicate_claims(claims)

    print("Empty input:", find_duplicate_claims([]))
    print("Duplicate submissions:")
    for first_id, repeated_id, normalized_key in duplicates:
        print(first_id, "and", repeated_id, "->", normalized_key)
    assert len(duplicates) == 1

    print(
        "Expected time O(n), worst O(n^2) under hash collisions, space O(n). "
        "Dictionary collisions are resolved by comparing complete tuple keys."
    )
