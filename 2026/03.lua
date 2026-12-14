require 'pl'
stringx.import()
local m = file.read("03.txt")
    :splitlines()
    :map(ln -> List(ln):map(c -> (c == "#" ? 1 : 0)))

local nr, nc = m:len(), m[1]:len()
assert(nr == nc)

local function part1(m, sz)
    local tot = 0
    for r = 1, sz-1 do
        for c = 1, sz-1 do
            if m[r][c] ~= 1 then continue end
            for d = 1,sz-r do
                if m[r][c+d] == 1 and m[r+d][c+d] == 1 and m[r+d][c] == 1 then
                    tot += 1
                end
            end
        end
    end
    return tot
end

print(part1(m,nr))

local function part2(m, sz)
    local tot = 0
    for r = 1, sz-1 do
        for c = 1, sz-1 do
            if m[r][c] ~= 1 then continue end
            for dr = 0,sz-r do
                if m[r+dr] == nil then continue end
                for dc = 1,sz-c do
                    if m[r+dr+dc] == nil or m[r+dc] == nil then continue end
                    if m[r+dr][c+dc] == 1 and m[r+dr+dc][c+dc-dr] == 1 and m[r+dc][c-dr] == 1 then
                        tot += 1
                    end
                end
            end
        end
    end
    return tot
end

print(part2(m, nr))

--vim:sts=4:ts=4:sw=4:et

