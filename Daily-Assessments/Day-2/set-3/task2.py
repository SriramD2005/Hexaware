def index_parcels(parcels, scans):
    """Return a tracking lookup and repeated (tracking number, hub) scans."""
    lookup = {tracking_number: details for tracking_number, details in parcels}
    seen_scans = set()
    duplicates = []

    for tracking_number, hub_code in scans:
        if tracking_number not in lookup:
            raise KeyError("scan references unknown parcel: " + tracking_number)
        key = tracking_number, hub_code
        if key in seen_scans:
            duplicates.append(key)
        else:
            seen_scans.add(key)
    return lookup, duplicates


if __name__ == "__main__":
    parcels = [
        ("TRK100", "Books to H04"),
        ("TRK200", "Shoes to H08"),
        ("TRK300", "Laptop to H02"),
    ]
    scans = [
        ("TRK100", "H01"),
        ("TRK200", "H02"),
        ("TRK100", "H01"),
        ("TRK100", "H03"),
        ("TRK200", "H02"),
    ]
    lookup, duplicates = index_parcels(parcels, scans)
    print("Tracking lookup TRK200:", lookup.get("TRK200"))
    print("Repeated scans at the same hub:", duplicates)
    print("Expected time O(p+s), space O(p+s), where p=parcels and s=scans.")
