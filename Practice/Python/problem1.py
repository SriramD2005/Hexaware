ids = eval(input("give the category ids: "))

class BSTNode:
    def __init__(self, data, left = None, right = None):
        self.data = data
        self.left = left
        self.right = right

def insert(node, data):
    if node is None: return BSTNode(data)
    if (data <= node.data): node.left = insert(node.left, data)
    else: node.right = insert(node.right, data)
    return node

def preorder(node):
    if node is None: return []
    return [node.data] + preorder(node.left) + preorder(node.right)

def inorder(node):
    if node is None: return []
    return inorder(node.left) + [node.data] + inorder(node.right)

def postorder(node):
    if node is None: return []
    return postorder(node.left) + postorder(node.right) + node.data

dummy = BSTNode(float('-inf'))
for id in ids:
    insert(dummy, id)
root = dummy.right
print(inorder(root))