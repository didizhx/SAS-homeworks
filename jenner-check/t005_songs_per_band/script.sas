libname Ch6 "%sysfunc(pathname(work))";
data ch6.iluvthe80s; input band :$12. song :$14. genre :$6. length; datalines;
Duran 'Rio' Pop 4.5
Duran 'Hungry' Pop 3.9
Madonna 'Holiday' Pop 3.6
Metallica 'OneSong' Metal 7.4
Metallica 'Master' Metal 8.6
Scorpions 'Wind' Metal 5.1
Prince 'Kiss' Funk 3.7
Prince 'Cream' Funk 4.2
;
run;

*Question 34;
*PART A:;
proc sort data = ch6.iluvthe80s out = bands_sorted;
	by band;
run;

data SongsperBand; 
set bands_sorted;
by band;
if first.band then total = 0;
total + 1; run;

*Part B;
proc sort data = ch6.iluvthe80s out = genre_sorted;
by genre; run;

proc means data = genre_sorted median noprint;
by genre;
var length;
output out = med_length(drop=_type_ _freq_) median(length) = MedianLength;
run;

*PART C:;
proc sort data = SongsperBand;
	by genre;
run;

data counts_with_median;
	merge SongsperBand med_length;
	by genre;
run;
