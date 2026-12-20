class Node:
    def __init__(self, code):
        self.code = code
        self.left = None
        self.right = None


class HubBST:
    def __init__(self):
        self.root = None
        self.size = 0

    def insert(self, code):
        if self.root is None:
            self.root = Node(code)
            self.size = 1
            return True
        current = self.root
        while True:
            if code == current.code:
                return False
            if code < current.code:
                if current.left is None:
                    current.left = Node(code)
                    self.size += 1
                    return True
                current = current.left
            else:
                if current.right is None:
                    current.right = Node(code)
                    self.size += 1
                    return True
                current = current.right

    def search(self, code):
        current = self.root
        while current is not None:
            if current.code == code:
                return True
            current = current.left if code < current.code else current.right
        return False

    def height(self):
        def node_height(node):
            if node is None:
                return -1
            return 1 + max(node_height(node.left), node_height(node.right))

        return node_height(self.root)


if __name__ == "__main__":
    insertion_order = ["H50", "H30", "H70", "H20", "H40", "H60", "H80"]
    tree = HubBST()
    for code in insertion_order:
        tree.insert(code)
    print("Insertion order:", insertion_order)
    print("Search H60:", tree.search("H60"))
    print("Height in edges:", tree.height())

    sorted_tree = HubBST()
    for code in sorted(insertion_order):
        sorted_tree.insert(code)
    print("Height after sorted insertion:", sorted_tree.height())
    print(
        "Sorted insertion creates a chain: height n-1, so search/insert "
        "degrade from O(log n) to O(n)."
    )
