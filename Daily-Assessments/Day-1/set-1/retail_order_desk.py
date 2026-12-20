import csv
from time import perf_counter
from collections import deque
from random import *
orders = []

with open("Day-1/orders.csv", 'r', newline="") as file:
    reader = csv.reader(file)
    next(reader) #skipping header

    for row in reader:
        orders.append((
            int(row[0]),
            int(row[1]),
            float(row[2]),
            row[3]
        ))

# benchmarking linear and binary search by order id
target = 45000
#orders are already sorted
#Linear:
start = perf_counter()
for order in orders:
    if target == order[0]:
        print("target found:", order)
        break
print("time taken(Linear):", perf_counter() - start)
#Binary:

start = perf_counter()
low, high = 0, len(orders) - 1
while (low <= high):
    mid = (low + high) // 2
    if (mid < target): low = mid + 1
    elif (mid > target): high = mid - 1
    else:
        print("target found: ", orders[mid])
        break
print("time taken(binary): ", perf_counter() - start)

print("-------sorting--------")
#sorting by amount for 10,000 records
def insertion_sort(orders): # O(n^2)
    for i in range(len(orders)):
        curr = orders[i]
        j = i - 1
        while (j >= 0 and orders[j][2] > curr[2]):
            orders[j + 1] = orders[j]
            j -= 1
        orders[j + 1] = curr

def quick_sort(orders):  #O(n logn)
    if (len(orders) <= 1): return orders
    piv_idx = len(orders) -1
    pivot = orders[piv_idx][2]
    sort_idx = 0
    for i in range(piv_idx):
        if (orders[i][2] > pivot):
            (orders[sort_idx], orders[i]) = (orders[i], orders[sort_idx])
            sort_idx += 1
    (orders[sort_idx], orders[piv_idx]) = (orders[piv_idx], orders[sort_idx])
    return quick_sort(orders[:sort_idx]) + [orders[sort_idx]] + quick_sort(orders[sort_idx + 1:])

start = perf_counter()
insertion_sort(orders=orders[:10000])
print("time taken at O(n^2):", perf_counter() - start)
start = perf_counter()
quick_sort(orders[:10000])
print("time taken at O(nlogn):", perf_counter() - start)
start = perf_counter()
orders[:10000].sort()
print("time taken at built in:", perf_counter() - start)

print("------finding duplicates--------")

seen = set()
print(orders[0][3])
for order in orders:
    key = (order[1], order[2], order[3][:16])
    if (key in seen):
        print("found duplicate:", key)
    seen.add(key)
print("space: O(n)")
print("time: O(n)")

print("-------stack and queue-------------")
stack = deque()
for _ in range(10):
    edit = orders[randint(0, 50000)]
    stack.append((edit[0], edit[:]))
    edit = list(edit)
    edit[2] = randint(100, 10000)
#undo
last_edit = stack.pop()
orders[last_edit[0]] = last_edit[1] #orderid is the index

class Queue:
    def __init__(self, orders):
        self.orders = orders

    def enqueue(self, order):
        self.orders.append(order)

    def dequeue(self):
        if not self.orders: return None
        return self.orders.pop(0)
#dipatching simulation
order_queue = Queue([])
for i in range(10):
    print("enquiving: ", orders[i])
    order_queue.enqueue(orders[i])
for i in range(10):
    print("dispatching:", order_queue.dequeue())

print("--------coin change---------")
#greedy
def coin_change_greedy(coins, target):
    coins.sort(reverse = True)
    coin_count = 0
    for coin in coins:
        while (target >= coin):
            target -= coin
            coin_count += 1
        if (target == 0): return coin_count
        if (target < 0): return None
print("gready fails at: coins[1, 3, 4], target(6)", coin_change_greedy([1,3,4],6))

#dp
def coin_change_dp(coins, target):
    INF = float("inf")
    dp = [INF] * (target + 1)
    dp[0] = 0
    for amount in range(1, len(dp)):
        min_coin = INF
        for coin in coins:
            if amount >= coin:
                min_coin = min(min_coin, dp[amount - coin] + 1)
        dp[amount] = min_coin
    return dp[target] if dp[target] != INF else None
print("dp solution:", coin_change_dp([1, 3, 4], 6))