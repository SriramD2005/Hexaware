scores = eval(input("scores: "))
target = int(input("target: "))

def twoSum(scores, target):
    i = 0
    j = len(scores) - 1
    while (i < j):
        sum = scores[i] + scores[j]
        if (sum < target): i += 1
        elif sum > target: j -= 1
        else:
            return (scores[i], scores[j])
    return None

print(twoSum(scores, target))