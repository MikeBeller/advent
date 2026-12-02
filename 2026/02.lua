
local path = io.open("02.txt"):read("a")
local code = {r=0, o=1, y=2, g=3, b=4, v=5}
local dst,pos = 0,0
for i = 1, #path do
    local nxt = code[path:sub(i,i)]
    dst = dst + (nxt - pos - 1) % 6 + 1
    pos = nxt
end
print(dst)


