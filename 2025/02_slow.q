inp: "J"$' "-" vs' "," vs first read0 `:02.txt
range:{x + til 1+ y - x}
rep:{[s;i]
  c:count s; if[(c<i) or 0 <> c mod i ; :0b];
  xs: ((count s) div i) cut s;
  all (xs[0]~) each xs}
fake:{rep[string x;2]}
fakerange:{r:range[x@0;x@1]; sum r where fake each r}
show sum fakerange each inp

/ part 2
/ fake:{any rep[string x;] each range[1;(count string x) div 2]}
/ show sum fakerange each inp

\\
