test_one = "roygbv" # 11
test_two = "vbgyor" # 30
test_thr = "vvvvvv" # 35

track = "roygbv"

parse = lambda f: [x.strip() for x in open(f)][0]

def dist(x, y):
    d = track.index(y) - track.index(x)
    if d == 0:
        return 6
    elif d < 0:
        return 6 + d
    else:
        return d
    
def solve_one(x):
    curr = "r"
    distance = 0
    for c in x:
        distance += dist(curr, c)
        curr = c
    return distance

assert solve_one(test_one) == 11, "Part One, test one is wrong."
assert solve_one(test_two) == 30, "Part One, test two is wrong."
assert solve_one(test_thr) == 35, "Part one, test three is wrong."

parsed = parse("day2.txt")
print(solve_one(parsed))


def previous(c):
    if c != "r":
        return track[track.index(c) - 1]
    else:
        'v'
        

def solve_two(x):
    rank = {c: (i - 1) % len(track) for i, c in enumerate(track)}
    sorted_x = "".join(sorted(x, key=rank.get, reverse=True))
    return solve_one(sorted_x)
    

test_fou = "vrvbvg" # 33
test_fiv = "groovyyoyo" # 55
test_six = "roygbvroygbvroygbv" # 103

assert solve_two(test_fou) == 33, "Part Two, test four is wrong."
assert solve_two(test_fiv) == 55, "Part Two, test five is wrong."
assert solve_two(test_six) == 103, "Part Two, test six is wrong."

print(solve_two(parsed))

