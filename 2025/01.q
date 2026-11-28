inp: {(-1+2*("L"=x[0]))*"I"$(1_x)} each read0 `:01.txt
show sum 0=  50 {(x+y) mod 100}\ inp
p2:{(tot;c):x; dr:signum(y);
  ys:(tot+(dr* til (dr*y))) mod 100;
  ((tot+y) mod 100; c + sum 0= ys)}
show ((50;0) p2/ inp)[1]
\\
