from collections import Counter
from math import prod


most_common = lambda c: sorted(c.items(), key=lambda kv: kv[1], reverse=True)[:3]
least_common = lambda c: sorted(c.items(), key=lambda kv: kv[1])[:3]
solve = lambda f, l: prod([x[0] for x in l(Counter([int(x.strip()) for x in open(f)]))])

assert solve("day1.test.txt", most_common) == 186276, "Part One test failed."
print(solve("day1.txt", most_common))

assert solve("day1.test.txt", least_common) == 193050, "Part Two test failed."
print(solve("day1.txt", least_common))
