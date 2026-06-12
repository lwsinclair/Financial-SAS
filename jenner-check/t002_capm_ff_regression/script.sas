ods _all_ close;    *ODS stands for 'output delivery system';
ods listing;

/* Mock Fama-French daily factors: date, mktrf, hml, smb, rf
   Mirrors the structure of FF_Daily_Factors_1990_2020 */
data ff_raw;
input date mktrf hml smb rf;
format date date9.;
datalines;
10957 0.0082 -0.0012 0.0034 0.000196
10958 0.0045  0.0021 -0.0015 0.000196
10961 0.0123 -0.0034 0.0056 0.000196
10962 -0.0067 0.0045 -0.0023 0.000196
10963 0.0034  0.0012 0.0018 0.000196
10964 -0.0089 -0.0056 0.0041 0.000196
10967 0.0056  0.0034 -0.0028 0.000196
10968 0.0078 -0.0023 0.0052 0.000196
10969 0.0091  0.0067 -0.0034 0.000196
10970 -0.0034 0.0023 0.0019 0.000196
10971 0.0112 -0.0045 0.0067 0.000196
10974 -0.0078 0.0056 -0.0041 0.000196
10975 0.0045 -0.0012 0.0028 0.000196
10976 0.0067  0.0034 -0.0019 0.000196
10977 -0.0023 0.0045 0.0034 0.000196
10980 0.0089 -0.0067 0.0056 0.000196
10981 0.0034  0.0023 -0.0028 0.000196
10982 0.0123 -0.0034 0.0041 0.000196
10983 -0.0056 0.0045 0.0023 0.000196
10984 0.0145 -0.0056 0.0078 0.000208
10987 -0.0123 0.0067 -0.0045 0.000208
10988 0.0089 -0.0034 0.0056 0.000208
10989 0.0056  0.0045 -0.0034 0.000208
10990 -0.0078 -0.0023 0.0041 0.000208
10993 0.0034  0.0056 0.0023 0.000208
;

/* Mock stock return data: date, permno, ret
   Mirrors the structure of Stock_Data_1990_2019 with permnos 10107, 12060, 12282 */
data stock_raw;
input date permno ret;
format date date9.;
datalines;
10957 10107 0.0125
10957 12060 0.0089
10957 12282 -0.0034
10958 10107 -0.0067
10958 12060 0.0145
10958 12282 0.0078
10961 10107 0.0234
10961 12060 -0.0123
10961 12282 0.0056
10962 10107 -0.0145
10962 12060 0.0067
10962 12282 -0.0089
10963 10107 0.0089
10963 12060 0.0034
10963 12282 0.0112
10964 10107 -0.0178
10964 12060 -0.0045
10964 12282 0.0034
10967 10107 0.0134
10967 12060 0.0123
10967 12282 -0.0056
10968 10107 0.0167
10968 12060 -0.0089
10968 12282 0.0078
10969 10107 0.0201
10969 12060 0.0156
10969 12282 -0.0034
;

data one (drop=date);
set ff_raw;
year =year(date);
month=month(date);
day=day(date);
run;

data two (drop=date);
set stock_raw; *This dataset holds the daily returns to 3 permnos - 10107, 12060, 12282;
year =year(date);
month=month(date);
day=day(date);
run;

proc sort data=one;
by year month day;*By default, sorts are increasing. If you want a variable sorted in a decreasing manner, precede it with a DESCENDING statement;
run;

proc sort data=two;
by year month day permno;
run;

data full;
merge two(in=x) one; *The "in=" statement creates a temporary variable equal to 1 if the observation is in the data set, and 0 otherwise.;
by year month day;

*if permno ne 10107 then delete; *drops observations that don't have permno = 10107;
if x ne 1 then delete;
ex_ret=ret-rf;
run;


proc sort data=full;
by permno year month;
run;


proc reg data=full outest=capm_params;
by permno;
model ex_ret = mktrf;
run;
quit;



proc reg data=full outest=ff_params; * tableout;
by permno;
model ex_ret = mktrf hml smb;
run;



proc means data=full;
by permno;
var ret;
output out=sample_statistics;
run;

proc univariate data=full;
by permno;
var ret;
output out=deciles pctlpre=r pctlpts=10 20 30 40 50 60 70 80 90 100;
run;
