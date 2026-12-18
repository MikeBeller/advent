assert:{if[not all x;'`assert]}
qf:{x[where "?"=x]:x@ first where "?" <> x; x}
inp:read0 `:04.txt

matchl:{[pp;l]
  ps: pp@ value group (count pp)#til l;
  all {all x = first x} each qf each ps
  }

plen:{[pp] ({not matchl[x;y]}[pp]) (1+)/1}

assert plen("o??v???y") = 5
assert plen("??bg?v??") = 4
assert plen("??b?????") = 1
assert plen("rgbrgbrgbr") = 3
assert plen("????") = 1
assert plen("??b?????") = 1

show sum plen each inp;

/ part 2
p2i: "" sv inp
show plen[p2i];
\\


