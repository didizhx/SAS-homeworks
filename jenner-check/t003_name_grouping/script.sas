/* the course's Ch6 library is not available here: point it at WORK and build small stand-ins */
libname Ch6 "%sysfunc(pathname(work))";
data ch6.australia; input Name :$10.; datalines;
Jack
Oliver
Chloe
;
data ch6.brazil; input Menina :$10. Menino :$10.; datalines;
Maria Miguel
Ana Arthur
Julia Heitor
;
data ch6.france; input Fille :$10. Garcon :$10.; datalines;
Lea Gabriel
Emma Raphael
Chloe Louis
;
data ch6.india; input Laraki :$10. Laraka :$10.; datalines;
Aadhya Aarav
Diya Vihaan
Anaya Arjun
;
data ch6.russia; input Devushka :$10. Malchik :$10.; datalines;
Sofia Alexander
Anna Maxim
Maria Ivan
;
run;

*Question 29;
*Countries data;
DATA australia;
SET ch6.australia;
rank = _N_;
Country = 'Australia';
RUN;

DATA brazil;
SET ch6.brazil;
rank = _N_;
Rename Menina = Girl Menino = Boy;
Country = 'Brazil';
RUN;
DATA france;
SET ch6.france;
rank = _N_;
Rename Fille = Girl Garcon = Boy;
Country = 'France';
RUN;
DATA india;
SET ch6.india;
rank = _N_;
Rename Laraki = Girl Laraka = Boy;
Country = 'India';
RUN;

DATA russia;
SET ch6.russia;
rank = _N_;
Rename Devushka = Girl Malchik = Boy;
Country = 'Russia';
RUN;

*Grouping;
DATA groupcountry;
SET australia russia india brazil france;
RUN;
PROC PRINT DATA = groupcountry;
RUN;

*Grouping by rank;
DATA groupinterleav;
SET australia russia india brazil france;
BY rank;
PROC PRINT DATA = groupinterleav;
RUN;
