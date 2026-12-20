import csv
import random
from datetime import datetime, timedelta
with open("Day-1/orders.csv", 'w', newline = "") as file:
    writer = csv.writer(file)
    writer.writerow(['order_id', 'customer_id', 'amount', 'created_at'])
    start = datetime(2026, 1, 1)
    for i in range(50000):
        order_id = i
        customer_id = random.randint(1, 50000)
        amount = round(random.uniform(100, 10000), 2)
        created_at = start + timedelta(minutes=random.randint(100, 100000))
        writer.writerow([order_id, customer_id, amount, created_at])

print("generated 50000 rows of orders")