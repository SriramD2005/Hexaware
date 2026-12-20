class Node:
    def __init__(self, claim_id):
        self.claim_id = claim_id
        self.left = None
        self.right = None


class ClaimBST:
    def __init__(self):
        self.root = None

    def insert(self, claim_id):
        if self.root is None:
            self.root = Node(claim_id)
            return True
        current = self.root
        while True:
            if claim_id == current.claim_id:
                return False
            if claim_id < current.claim_id:
                if current.left is None:
                    current.left = Node(claim_id)
                    return True
                current = current.left
            else:
                if current.right is None:
                    current.right = Node(claim_id)
                    return True
                current = current.right

    def search(self, claim_id):
        current = self.root
        while current is not None:
            if claim_id == current.claim_id:
                return True
            current = (
                current.left if claim_id < current.claim_id else current.right
            )
        return False

    def inorder(self):
        result = []

        def visit(node):
            if node is not None:
                visit(node.left)
                result.append(node.claim_id)
                visit(node.right)

        visit(self.root)
        return result

    def preorder(self):
        result = []

        def visit(node):
            if node is not None:
                result.append(node.claim_id)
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
                result.append(node.claim_id)

        visit(self.root)
        return result


if __name__ == "__main__":
    empty_tree = ClaimBST()
    assert empty_tree.search(123) is False
    assert empty_tree.inorder() == []
    print("Empty-tree search:", empty_tree.search(123))

    claim_ids = [4107, 4020, 4305, 4012, 4055, 4210, 4401]
    tree = ClaimBST()
    for claim_id in claim_ids:
        tree.insert(claim_id)
    duplicate_inserted = tree.insert(4055)

    print("Duplicate 4055 inserted:", duplicate_inserted)
    print("Search 4210:", tree.search(4210))
    print("Inorder:  ", tree.inorder())
    print("Preorder: ", tree.preorder())
    print("Postorder:", tree.postorder())
    print("Inorder is sorted because it visits left, node, then right.")
    print("Average O(log n) if balanced; worst O(n); space O(n).")
