/* PRESS optmal*/
proc GLMselect data=price;
 model ULTA =  BBWI ETSY LULU MGM NKE RL WYNN YUM/selection=stepwise(choose=PRESS);
run;
proc reg data=price;
model ULTA = BBWI ETSY LULU MGM NKE RL WYNN YUM;
run;
