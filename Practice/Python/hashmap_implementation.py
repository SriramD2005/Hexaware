class HashMap:
    def __init__(self, m):
        self.buckets = [[] for _ in range(m)]
        self.m = m

    def hash(self, data):
        return data % self.m

    def insert(self, data:tuple):
        idx = self.hash(data[0])
        bucket = self.buckets[idx]
        for i, (key, value) in enumerate(bucket):
            if (key == data[0]):
                bucket[i] = (key, value)
                return
        bucket.append(data)

    def search(self, req_key):
        idx = self.hash(req_key)
        bucket = self.buckets[idx]
        for key, value in bucket:
            if (key == req_key): return value
        return None

hashmap = HashMap(5)
students = [(1, 'abc'), (2, 'xyz'), (6, 'ijk')]
for student in students:
    hashmap.insert(student)
print(hashmap.search(6))
print(hashmap.buckets)