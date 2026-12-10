libname Ch6 "%sysfunc(pathname(work))";
data ch6.aveprices;
input year commodity :$5. month price;
datalines;
2019 Egg 1 1.20
2019 Egg 2 1.25
2019 Egg 3 1.31
2019 Gas 1 2.40
2019 Gas 2 2.52
2019 Gas 3 2.61
2019 Milk 1 3.10
2019 Milk 2 3.12
2019 Milk 3 3.20
2020 Egg 1 1.10
2020 Egg 2 1.15
2020 Egg 3 1.18
2020 Gas 1 2.20
2020 Gas 2 2.05
2020 Gas 3 1.98
2020 Milk 1 3.25
2020 Milk 2 3.30
2020 Milk 3 3.28
;
run;

*Question 31;
proc sort data = Ch6.aveprices out = aveprices_sorted;
by year commodity;
run;
proc means data = aveprices_sorted noprint;
by year commodity;
output out = aveprices_means(drop = _type_ _freq_) mean(price) = YearMeanPrice;
run;
proc transpose data = aveprices_sorted prefix = Month out = aveprices_transpose(drop = _label_ _name_);
by year commodity;
var price;
run;
data aveprices_two;
merge aveprices_transpose aveprices_means;
by year commodity;
run;
data eggs gas milk;
set aveprices_two;
if commodity = "Egg" then output eggs;
else if commodity = "Gas" then output gas;
else if commodity = "Milk" then output milk;
run;
