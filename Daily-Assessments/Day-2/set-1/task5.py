def find_pairs(sorted_values, target):
    left = 0
    right = len(sorted_values) - 1
    pairs = []

    while left < right:
        total = sorted_values[left] + sorted_values[right]
        if total == target:
            pairs.append((sorted_values[left], sorted_values[right]))
            left_value = sorted_values[left]
            right_value = sorted_values[right]
            while left < right and sorted_values[left] == left_value:
                left += 1
            while left < right and sorted_values[right] == right_value:
                right -= 1
        elif total < target:
            left += 1
        else:
            right -= 1
    return pairs


if __name__ == "__main__":
    order_values = [5, 10, 20, 20, 40, 60, 80, 100]
    gift_card_value = 100
    print("Sorted order values:", order_values)
    print("Gift-card value:", gift_card_value)
    print("Distinct matching value pairs:", find_pairs(order_values, gift_card_value))
    print("Time O(n), auxiliary space O(1), excluding returned pairs.")
