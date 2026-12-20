import re


def is_route_palindrome(description):
    hubs = [token.casefold() for token in re.findall(r"[A-Za-z0-9]+", description)]
    if not hubs:
        return False

    left = 0
    right = len(hubs) - 1
    while left < right:
        if hubs[left] != hubs[right]:
            return False
        left += 1
        right -= 1
    return True


if __name__ == "__main__":
    route = "H01 -> h02 / H03 -> H02 -> h01"
    other_route = "H01 -> H02 -> H03"
    print("Route:", route)
    print("Palindrome:", is_route_palindrome(route))
    print("Route:", other_route)
    print("Palindrome:", is_route_palindrome(other_route))
    print("Tokenization O(n), two-pointer check O(h); space O(h).")
