xs: first read0 `:02.txt
cb: "roygbv"!0 1 2 3 4 5
ps: cb[xs]
show sum 1+ (-1 + deltas ps) mod 6

cs: count each group ps 
p:0
d:0
do[count ps;
    cs:: k!cs k:where cs>0;
    n:1 + (p-(key cs)-1) mod 6;
    m:max n;
    d:: d + m;
    k: (key cs)[n?m];
    cs[k]: cs[k] - 1;
    p:: k]
show d
show cs

\\

