*For working with PA6 DATA (It has all the quarterly S&P, Gold returns, and CAPE Data);

/* Mock PA6 dataset: Cape, Gold_pr, _7_yr_ret (7-year S&P return), _7_yr_ret_gold */
data PA6_Data;
input Cape Gold_pr _7_yr_ret _7_yr_ret_gold;
datalines;
15.2 285.40 0.1240 0.0320
18.7 312.80 0.0890 -0.0150
22.3 340.20 0.0650 0.0480
12.4 275.60 0.1580 0.0210
25.6 380.50 0.0430 -0.0320
19.8 325.70 0.0780 0.0150
28.4 410.30 0.0280 -0.0480
16.5 290.90 0.1120 0.0380
21.0 355.10 0.0710 0.0060
30.2 445.60 0.0150 -0.0610
14.1 268.40 0.1420 0.0290
23.8 365.80 0.0560 0.0120
17.3 298.20 0.1050 0.0250
26.9 395.40 0.0360 -0.0220
20.5 338.60 0.0820 0.0080
13.7 272.30 0.1490 0.0340
29.0 425.70 0.0200 -0.0540
24.5 372.90 0.0490 0.0050
18.1 308.50 0.0940 0.0190
27.6 405.80 0.0310 -0.0390
;

*Part A: For 7 year ahead return vs cape;
proc reg data=PA6_Data;
model _7_yr_ret = Cape;
run;
quit;
*Part A: For 7 year ahead return vs cape and real price of gold;
proc reg data=PA6_Data;
model _7_yr_ret = Cape Gold_pr;
run;
quit;

*Part B: For 7 year ahead return of gold vs cape;
proc reg data=PA6_Data;
model _7_yr_ret_gold = Cape;
run;
quit;

*Part B: For 7 year ahead return of gold vs cape and real price of gold;
proc reg data=PA6_Data;
model _7_yr_ret_gold = Cape Gold_pr;
run;
quit;
