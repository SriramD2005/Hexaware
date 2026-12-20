def merge_sorted_claims(first, second):
    left = 0
    right = 0
    merged = []

    while left < len(first) and right < len(second):
        if first[left] <= second[right]:
            merged.append(first[left])
            left += 1
        else:
            merged.append(second[right])
            right += 1

    merged.extend(first[left:])
    merged.extend(second[right:])
    return merged


if __name__ == "__main__":
    north_region = [1002, 1007, 1012, 1020]
    south_region = [1001, 1007, 1015, 1021]
    print("Empty + sorted:", merge_sorted_claims([], [3, 5, 8]))
    print("Merged claims:", merge_sorted_claims(north_region, south_region))
    print("Time O(m+n), output space O(m+n); no re-sorting is needed.")
