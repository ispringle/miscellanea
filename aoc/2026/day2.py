calc = lambda s, P="roygbv".index: sum((P(b) - P(a) - 1) % 6 + 1 for a, b in zip(("r", *s), s))
best = lambda s: calc(sorted(s, key="rvbgyo".index))

def check(f, cases):
    for s, want in cases:
        assert f(s) == want, f"{f.__name__}: {s}"

check(calc, [("roygbv", 11), ("vbgyor", 30), ("vvvvvv", 35)])
check(best, [("vrvbvg", 33), ("groovyyoyo", 55), ("roygbvroygbvroygbv", 103)])

d = open("day2.txt").read().strip()
print(calc(d), best(d))
