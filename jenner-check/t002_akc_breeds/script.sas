* Question 44;
* 4 Variables and 173 observations;
data AKC;
infile datalines
missover;
input Breed & $35. RankingY1 & RankingY2 & RankingY3 & RankingY4 &;
datalines;
Labrador Retriever  1  1  1  1
German Shepherd  2  2  2  2
Golden Retriever  3  3  4  3
Beagle  4  5  5  4
Bulldog  5  4  3  5
Poodle  6  7  8
;
run;
proc print data = AKC;
run;
