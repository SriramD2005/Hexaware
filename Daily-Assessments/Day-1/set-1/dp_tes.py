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
print(coin_change_dp([1, 3, 4], 6))