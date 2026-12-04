
local path = io.open("02.txt"):read("a")
local code = {r=0, o=1, y=2, g=3, b=4, v=5}

-- part 1
local dst,pos = 0,0
for i = 1, #path do
    local nxt = code[path:sub(i,i)]
    dst = dst + (nxt - pos - 1) % 6 + 1
    pos = nxt
end
print(dst)

-- part 2
local cs = {0,0,0,0,0,0}
for i = 1, #path do
    local c = code[path:sub(i,i)]
    cs[c+1] = cs[c+1] + 1
end


dst,pos = 0,1
for i = 1, #path do
    for j = 6,1,-1 do
        local np = (pos + j - 1) % 6 + 1
        if cs[np] > 0 then
            cs[np] = cs[np] - 1
            dst = dst + j
            pos = np
            break
        end
    end
end
print(dst)
