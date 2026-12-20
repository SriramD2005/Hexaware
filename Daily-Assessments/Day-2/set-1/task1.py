class Node:
    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None


class CategoryBST:
    def __init__(self):
        self.root = None

    def insert(self, category):
        if self.root is None:
            self.root = Node(category)
            return True

        current = self.root
        while True:
            if category == current.value:
                return False
            if category < current.value:
                if current.left is None:
                    current.left = Node(category)
                    return True
                current = current.left
            else:
                if current.right is None:
                    current.right = Node(category)
                    return True
                current = current.right

    def search(self, category):
        current = self.root
        while current is not None:
            if category == current.value:
                return True
            current = current.left if category < current.value else current.right
        return False

    def inorder(self):
        result = []

        def visit(node):
            if node is not None:
                visit(node.left)
                result.append(node.value)
                visit(node.right)

        visit(self.root)
        return result

    def preorder(self):
        result = []

        def visit(node):
            if node is not None:
                result.append(node.value)
                visit(node.left)
                visit(node.right)

        visit(self.root)
        return result

    def postorder(self):
        result = []

        def visit(node):
            if node is not None:
                visit(node.left)
                visit(node.right)
                result.append(node.value)

        visit(self.root)
        return result


if __name__ == "__main__":
    categories = [
        "Electronics", "Home", "Books", "Sports", "Clothing",
        "Garden", "Kitchen", "Toys", "Health", "Office",
        "Pets", "Music", "Travel", "Shoes", "Outdoor",
    ]
    tree = CategoryBST()
    for category in categories:
        tree.insert(category)

    print("Categories inserted:", len(categories))
    print("Search 'Kitchen':", tree.search("Kitchen"))
    print("Search 'Jewelry':", tree.search("Jewelry"))
    print("Inorder:  ", tree.inorder())
    print("Preorder: ", tree.preorder())
    print("Postorder:", tree.postorder())
    print("Average search/insert O(log n) when balanced; worst O(n); space O(n).")
