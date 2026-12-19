require 'pl'
stringx.import()
local ps = file.read("04.txt"):splitlines()

local function matchl(pp, l)
    local p = pp:slice(1,l) 
    local r = math.ceil(#pp/l) 
    for ii = 1,r do 
        local i = (ii-1) * l + 1 
        for j = 0,l-1 do
            if i + j > #pp then return true end
            if p[j+1] == '?' then p[j+1] = pp[i + j] end
            if pp[i + j] ~= '?' and p[j+1] ~= pp[i + j] then
                return false
            end
        end
    end
    return true
end

assert(matchl(List("rgbrgbrgbr"), 3))
assert(matchl(List("o??v???y"),5))

local function plen(pp)
    local pp = List(pp)
    for l = 1,#pp do
        if matchl(pp,l) then
            return l
        end
    end
    assert(false)
end

assert(plen("o??v???y") == 5)

local function part1(ps)
    local tot = 0
    for _,pp in ipairs(ps) do
        tot = tot + plen(pp)
    end
    return tot
end

print(part1(ps))
print(plen((""):join(ps)))

