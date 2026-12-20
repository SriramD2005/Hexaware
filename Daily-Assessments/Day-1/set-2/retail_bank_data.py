import random
from datetime import datetime, timedelta

random.seed(42)  # reproducible sample output

MERCHANTS = ["Amazon", "Flipkart", "Swiggy", "Zomato", "Uber", "BigBasket",
             "Reliance Fresh", "IRCTC", "Netflix", "Apollo Pharmacy"]

def generate_transactions(n=100_000):
    day_start = datetime(2026, 12, 18, 0, 0, 0)
    ids = random.sample(range(1, 10 * n), n)   # unique IDs
    ids.sort()                                 # sorted for binary search

    txns = []
    for txn_id in ids:
        account = random.randint(1000, 9000)
        amount = round(random.uniform(500, 10000), 2)
        merchant = random.choice(MERCHANTS)
        timestamp = day_start + timedelta(seconds=random.randint(0, 86_399))
        txns.append((txn_id, account, amount, merchant, timestamp))
    return txns

#txns = generate_transactions()