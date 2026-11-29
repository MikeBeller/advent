inp: "J"$' "-" vs' "," vs first read0 `:02.txt
range:{x + til 1+ y - x}
ilog10:{1 + `int$ floor xlog[10;x]}

show sum raze {(mn;mx):x; 
  xs:range[mn;mx];
  lg:ilog10 xs;
  md: `long$ xexp[10;(last lg) div 2];
  xs where (0= lg mod 2) and (xs mod md) = (xs div md)} each inp;

\\
