require 'pl'
stringx.import()
local m = file.read("03.txt")
    :splitlines()
    :map(ln -> List(ln):map(c -> (c == "#" ? 1 : 0)))

local nr, nc = m:len(), m[1]:len()
assert(nr == nc)

local function isbox(m, sz, r, c)
    if m[r][c] == 1 and m[r][c+sz] == 1 and m[r+sz][c] == 1 and m[r+sz][c+sz] == 1 then
        return 1
    end
    return 0
end

local function check(m, sz)
    local tot = 0
    for r = 1, nr-sz do
        for c = 1, nc-sz do
            tot += isbox(m, sz, r, c)
        end
    end
    return tot
end

local total = 0
for sz = 1, nr do
    total += check(m, sz)
end

print(total)
