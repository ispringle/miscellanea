from collections import Counter
from math import prod


most, least = slice(3), slice(-3, None)
solve = lambda f, s: prod(dict(Counter(map(int, open(f))).most_common()[s]))

assert solve("day1.test.txt", most) == 186276, "Part One test failed."
print(solve("day1.txt", most))

assert solve("day1.test.txt", least) == 193050, "Part Two test failed."
print(solve("day1.txt", least))
