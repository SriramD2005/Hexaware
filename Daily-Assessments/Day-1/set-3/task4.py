class Node:
    def __init__(self, value):
        self.value = value
        self.next = None


class WalkInQueue:
    """First-in, first-out token line implemented with linked nodes."""

    def __init__(self):
        self.front = None
        self.rear = None

    def enqueue(self, token):
        node = Node(token)
        if self.rear is None:
            self.front = node
        else:
            self.rear.next = node
        self.rear = node

    def dequeue(self):
        if self.front is None:
            raise IndexError("dequeue from empty walk-in queue")

        token = self.front.value
        self.front = self.front.next
        if self.front is None:
            self.rear = None
        return token

    def is_empty(self):
        return self.front is None


class RecentPatientsStack:
    """Last-in, first-out history of viewed patients."""

    def __init__(self):
        self.top = None

    def push(self, patient_id):
        node = Node(patient_id)
        node.next = self.top
        self.top = node

    def pop(self):
        if self.top is None:
            raise IndexError("pop from empty recent-patients stack")

        patient_id = self.top.value
        self.top = self.top.next
        return patient_id

    def is_empty(self):
        return self.top is None


if __name__ == "__main__":
    walk_ins = WalkInQueue()
    for token in ("W101", "W102", "W103"):
        walk_ins.enqueue(token)

    print("Walk-in line (FIFO):")
    while not walk_ins.is_empty():
        print("Serving", walk_ins.dequeue())

    history = RecentPatientsStack()
    for patient_id in (100012, 100034, 100056):
        history.push(patient_id)

    print("\nRecently viewed patients (most recent first):")
    while not history.is_empty():
        print(history.pop())

    print("\nQueue enqueue/dequeue: O(1) each; storage O(n)")
    print("Stack push/pop: O(1) each; storage O(n)")
