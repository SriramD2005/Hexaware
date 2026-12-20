class Node:
    def __init__(self, value):
        self.value = value
        self.next = None


class ManualReviewQueue:
    """Linked-node FIFO queue; uses no library collection."""

    def __init__(self):
        self.front = None
        self.rear = None
        self.size = 0

    def enqueue(self, transaction_id):
        node = Node(transaction_id)
        if self.rear is None:
            self.front = node
        else:
            self.rear.next = node
        self.rear = node
        self.size += 1

    def dequeue(self):
        if self.front is None:
            raise IndexError("dequeue from empty review queue")

        transaction_id = self.front.value
        self.front = self.front.next
        self.size -= 1
        if self.front is None:
            self.rear = None
        return transaction_id

    def is_empty(self):
        return self.front is None


class AdjustmentStack:
    """Linked-node LIFO stack; the latest adjustment is reversed first."""

    def __init__(self):
        self.top = None
        self.size = 0

    def push(self, adjustment):
        node = Node(adjustment)
        node.next = self.top
        self.top = node
        self.size += 1

    def pop(self):
        if self.top is None:
            raise IndexError("pop from empty adjustment stack")

        adjustment = self.top.value
        self.top = self.top.next
        self.size -= 1
        return adjustment

    def is_empty(self):
        return self.top is None


if __name__ == "__main__":
    review_queue = ManualReviewQueue()
    for transaction_id in (501, 502, 503):
        review_queue.enqueue(transaction_id)

    print("Manual-review queue (FIFO):")
    while not review_queue.is_empty():
        print("Reviewed transaction:", review_queue.dequeue())

    adjustments = AdjustmentStack()
    for adjustment in ("credit +20.00", "fee -5.00", "correction +3.00"):
        adjustments.push(adjustment)

    print("\nReverse last adjustment (LIFO):")
    while not adjustments.is_empty():
        print("Reversing:", adjustments.pop())

    print("\nComplexity per operation (n stored items):")
    print("Queue enqueue/dequeue: best/average/worst O(1); space O(n)")
    print("Stack push/pop: best/average/worst O(1); space O(n)")
    print("Linked nodes avoid shifting elements when removing from the front.")
