libname Ch6 "%sysfunc(pathname(work))";
data ch6.users; input userid name :$8.; datalines;
1 Ann
2 Bo
3 Cy
3 Cy
4 Di
;
data ch6.projects; input userid projectid enddate :date9.; format enddate date9.; datalines;
1 11 15JAN2020
1 12 .
2 21 03MAR2020
4 41 .
4 42 20APR2020
;
run;

*Question 33; 
proc sort data = ch6.users out = users_sorted nodup;
by userid;
run;

proc sort data = ch6.projects out = projects_sorted nodup;
by userid;
run;

data users_projects complete incompleted none;
merge users_sorted projects_sorted;
by userid;
if first.userid then total = 0;
if enddate <> . then total + 1;
if enddate <> . then output complete;
if enddate = . then output incompleted;
if projectid = . then output none;
output users_projects;
run;
