def find_pair(prices, budget):
    """
    Find two different items whose prices add up to exactly the budget.
    Return their positions (i, j) with i < j.
    If several pairs work, return any one of them.
    If no pair works, return None.
    An item cannot be used twice.
    """
    seen = {}
    for j, price in enumerate(prices):
        complement = budget - price
        if complement in seen:
            return (seen[complement], j)
        seen[price] = j
    return None

# ---- tests (don't change) ----
def check(prices, budget, should_exist):
    result = find_pair(prices, budget)
    if result is None:
        ok = not should_exist
    else:
        i, j = result
        ok = should_exist and i < j and prices[i] + prices[j] == budget
    print("PASS" if ok else "FAIL", prices, budget, "->", result)

check([2, 7, 11, 15], 9, True)
check([3, 2, 4], 6, True)
check([3, 3], 6, True)
check([-3, 4, 3, 90], 0, True)
check([1, 1, 5], 6, True)
check([1, 2, 3], 10, False)
check([], 5, False)
check([5], 10, False)
