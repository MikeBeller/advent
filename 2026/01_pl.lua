require 'pl'
local xs = seq.lines("01.txt"):map(tonumber)
local cs = xs:count_map():items():sorted(function (x,y) return x[2]<y[2] end)
print(cs[#cs][1] * cs[#cs-1][1] * cs[#cs-2][1])
print(cs[1][1] * cs[2][1] * cs[3][1])
