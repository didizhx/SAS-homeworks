*Question #43 ;
*3 Variables 10 observations ;
data cancerrate;
infile datalines;
input  Ranking 1-2 @5 CancerSite $ @18 IncidenceRate ;
datalines;
 1  Breast       124.3
 2  Prostate     119.8
 3  Lung          54.2
 4  Colorectal    46.7
 5  Bladder       21.4
 6  Melanoma      19.8
 7  Lymphoma      19.1
 8  Kidney        15.9
 9  Uterus        14.2
10  Pancreas      12.4
;
run;
proc print data = cancerrate;
run;
