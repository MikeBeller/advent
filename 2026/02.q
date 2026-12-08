xs: first read0 `:02.txt
cb: "roygbv"!0 1 2 3 4 5
ps: cb[xs]
show sum 1+ (-1 + deltas ps) mod 6

cs: count each group ps 
p:0
d:0
do[count ps;
    n:1 + (-1+p-(key cs)) mod 6;
    m:max n;
    d:: d + m;
    k: (key cs)[n?m];
    cs[k]: cs[k] - 1;
    if[0=cs[k]; cs:cs _ k];
    p:: k]
show d
\\
