data price_2;
set price;

 BBWI_sq = BBWI**2;
 LULU_sq = LULU**2;
 mgm_sq = mgm**2;
 nke_sq = nke**2;
 rl_sq = rl**2;
 wynn_sq = wynn**2;
 yum_sq = yum**2;

 LULU_NKE = LULU*NKE;
 MGM_WYNN = MGM*WYNN;


run;

proc reg data=price_2;
model ULTA =  BBWI LULU MGM NKE RL WYNN YUM BBWI_sq LUlU_sq mgm_sq nke_sq rl_sq wynn_sq yum_sq;
test BBWI_sq, LULU_sq ,mgm_sq ,nke_sq, wynn_sq, yum_sq;
run;

proc reg data=price_2;
model ULTA =  BBWI LULU MGM NKE RL WYNN YUM BBWI_sq mgm_sq nke_sq wynn_sq lulu_nke/r;
run;

proc GLM data=price_2;
	model ULTA= LULU | NKE/ solution;
	store GLMMODEL;
run;

proc PLM restore=GLMMODEL noinfo;
	effectplot slicefit(x=LULU sliceby=NKE);
	run;
proc GLM data=price_2;
	model ULTA= MGM | WYNN/ solution;
	store GLMMODEL;
run;

proc PLM restore=GLMMODEL noinfo;
	effectplot slicefit(x=MGM sliceby=WYNN);
	run;

proc reg data=price_2;
model ULTA =  BBWI LULU MGM NKE RL WYNN YUM BBWI_sq mgm_sq nke_sq wynn_sq lulu_nke MGM_WYNN;
run;
