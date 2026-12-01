require 'pl'
local xs = {}
for l in io.lines("01.txt") do xs[#xs+1] = tonumber(l) end
local cs = {}
for i = 1,#xs do cs[xs[i]] = (cs[xs[i]] or 0) + 1 end
local ss = {}
for k,_ in pairs(cs) do ss[#ss+1] = k end
table.sort(ss, function(k1,k2) return cs[k1]<cs[k2] end)
print(ss[#ss] * ss[#ss-1] * ss[#ss-2])
print(ss[1] * ss[2] * ss[3])

