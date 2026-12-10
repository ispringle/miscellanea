trees = {(x, y) for x, r in enumerate(open("day3.txt")) for y, c in enumerate(r) if c == '#'}
squares = [a==c for a,b in trees for c,d in trees if c >= a and d > b and {(a+d-b,b+a-c), (c+d-b,d+a-c)}<=trees]
print(sum(squares), len(squares))

# or in big gross oneliner
# print(sum(s := [a==c for t in [{(x, y) for x, r in enumerate(open("day3.txt")) for y, c in enumerate(r) if c == '#'}] for a,b in t for c,d in t if c >= a and d > b and {(a+d-b,b+a-c), (c+d-b,d+a-c)}<=t]), len(s))
