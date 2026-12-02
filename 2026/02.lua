local path = io.open("02.txt"):read("a")
local code = {r=0, o=1, y=2, g=3, b=4, v=5}
local dst = 0
local pos = 0
for i = 1, #path do
    local nxt = code[path:sub(i,i)]
    if nxt == pos then
        dst = dst + 6
    else
        dst = dst + (nxt - pos) % 6
    end
    pos = nxt
end
print(dst)
