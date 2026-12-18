import math
inp = open("04.txt").read().splitlines()

def matchl(pp, l):
    pp = list(pp)
    p = pp[:l]
    i = 0
    r = math.ceil(len(pp)/l)
    for ii in range(0, r):
        i = ii * l
        for j in range(l):
            if i + j >= len(pp):
                return True
            if p[j] == '?':
                p[j] = pp[i+j]
            if pp[i+j] != '?' and p[j] != pp[i+j]:
                return False
    print(pp,p)
    return True

def plen(pp):
    for l in range(1,len(pp)+1):
        if matchl(pp,l):
            return l
    assert False, "should match at full length"

assert plen("o??v???y") == 5
assert plen("??bg?v??") == 4
assert plen("??b?????") == 1
assert plen("rgbrgbrgbr") == 3
assert plen("????") == 1
assert plen("??b?????") == 1

def part1(inp):
    tot = 0
    for pp in inp:
        print(plen(pp))
        tot += plen(pp)
    return tot

assert part1(["rgbrgbrgbr","?rv","o??v???y","??bg?v??","??b?????","???"]) == 16

print(part1(inp))

print(plen("".join(inp)))
