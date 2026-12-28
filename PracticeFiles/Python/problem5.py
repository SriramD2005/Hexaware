def rolling_avg(marks, k):
    currSum = sum(marks[:k])
    maxAvg = currSum / k
    start = 0

    for end in range(k, len(marks)):
        currSum -= marks[start]
        currSum += marks[end]
        start += 1
        maxAvg = max(maxAvg, currSum / k)
    return maxAvg

marks = [10, 20, 30, 40, 50]
k = 3

print(rolling_avg(marks, k))