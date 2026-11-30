inp: "J"$' "-" vs' "," vs first read0 `:02.txt
range:{x + til 1+ y - x}
ndigits:{1 + `int$ floor xlog[10;x]}

p1check: {(mn;mx):x; 
  xs:range[mn;mx];
  nd:ndigits xs;
  md: `long$ xexp[10;(last nd) div 2];
  xs where (0= nd mod 2) and (xs mod md) = (xs div md)}

show sum raze p1check each inp;

/ return items in the list xs of nd-digit numbers
/ which are composed of any string digits repeated exactly n times
rcheck: {[nd;xs;n]
  md: `long$ xexp[10;nd div n];
  m:flip md vs xs;
  xs where all each m[;0] = m}

/ return items in the list which are "all repeats"
gcheck: {[nd; xs]
  s: 2 + til nd-1;
  distinct raze rcheck[nd;xs] each s where 0 = nd mod s}

/ returns list of items in the selected range that consist solely of any number of repeats
p2check: {(mn;mx):x; 
  xs:range[mn;mx];
  nd:ndigits xs;
  gs: xs@ group nd;
  sum raze gcheck'[key gs; value gs]}

/ gives a slightly wrong answer
show sum raze p2check each inp;
\\
