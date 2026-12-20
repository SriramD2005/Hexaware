from time import perf_counter


class ChainedHashTable:
    def __init__(self, capacity):
        if capacity <= 0:
            raise ValueError("capacity must be positive")
        self.buckets = [[] for _ in range(capacity)]

    def bucket_index(self, key):
        hash_value = 0
        for character in key:
            hash_value = (hash_value * 31 + ord(character)) % len(self.buckets)
        return hash_value

    def put(self, key, value):
        bucket = self.buckets[self.bucket_index(key)]
        for index, (stored_key, _) in enumerate(bucket):
            if stored_key == key:
                bucket[index] = (key, value)
                return
        bucket.append((key, value))

    def get(self, key):
        bucket = self.buckets[self.bucket_index(key)]
        for stored_key, value in bucket:
            if stored_key == key:
                return value
        return None


if __name__ == "__main__":
    small_table = ChainedHashTable(8)
    first_key_by_bucket = {}
    collision = None
    for number in range(100):
        key = "DEMO-{:03d}".format(number)
        bucket = small_table.bucket_index(key)
        if bucket in first_key_by_bucket:
            collision = first_key_by_bucket[bucket], key, bucket
            break
        first_key_by_bucket[bucket] = key

    first_key, second_key, bucket = collision
    small_table.put(first_key, "first product")
    small_table.put(second_key, "second product")
    print("Collision demo:")
    print(
        "{} and {} both use bucket {}".format(
            first_key, second_key, bucket
        )
    )
    print("Chained bucket contents:", small_table.buckets[bucket])
    assert small_table.get(first_key) == "first product"
    assert small_table.get(second_key) == "second product"

    sku_count = 100_000
    records = [
        ("SKU-{:06d}".format(number), "product-{}".format(number))
        for number in range(sku_count)
    ]
    chained = ChainedHashTable(262_147)
    built_in = {}
    for sku, product in records:
        chained.put(sku, product)
        built_in[sku] = product
    queries = [sku for sku, _ in records]

    start = perf_counter()
    chained_results = [chained.get(sku) for sku in queries]
    chained_seconds = perf_counter() - start

    start = perf_counter()
    builtin_results = [built_in.get(sku) for sku in queries]
    builtin_seconds = perf_counter() - start
    assert chained_results == builtin_results

    print("\nLook-ups:", len(queries))
    print("Chained table: {:.6f} seconds".format(chained_seconds))
    print("Built-in dict: {:.6f} seconds".format(builtin_seconds))
    print(
        "Expected lookup O(1), worst O(n) per lookup; chaining keeps "
        "colliding keys and checks key equality."
    )
