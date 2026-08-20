proc corr data=price;
var ULTA BBWI AMZN ETSY EXPE LULU MAR MGM NKE POOL RL ROST RCL SBUX TPR WYNN YUM;
run;


proc reg data=price;
model ULTA = BBWI AMZN ETSY EXPE LULU MAR MGM NKE POOL RL SBUX TPR WYNN YUM/selection=stepwise;
run;

proc reg data=price;
model ULTA = BBWI AMZN ETSY LULU MAR MGM NKE RL TPR WYNN YUM/VIF;
run;

proc reg data=price;
model ULTA = BBWI AMZN ETSY LULU MGM NKE RL TPR WYNN YUM/VIF;
run;

proc reg data=price;
model ULTA = BBWI ETSY LULU MAR MGM NKE RL TPR WYNN YUM/VIF;
run;
proc reg data=price;
model ULTA = BBWI ETSY LULU MGM NKE RL TPR WYNN YUM/VIF;
run;
proc reg data=price;
model ULTA = BBWI ETSY LULU MGM NKE RL WYNN YUM/VIF;
run;
