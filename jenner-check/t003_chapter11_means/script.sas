/*CHAPTER 11 PRACTICE*/
/*DATA*/
data kf;
	/*In Github Already*/
	input iv1 1 grade 2 iv2 3 sex $ 4 id $ 6-8 vocab 25-26 
			reading 27-28 spelling 29-30 capital 31-32 punc 33-34 
			usage 35-36 total1 37-38 maps 39-40 graphs 41-42 
			refer 43-44 total2 45-46 concepts 47-48 problem 49-50
			total3 51-52 composite 53-54;
	datalines;
1411 1                  282132284428333031473635253030
1412 2                  322534484830404034273442323734
1412 3                  343638464320374234333633443836
1412 4                  345038415140425334494549424643
1411 5                  373037464742435344404650454841
1411 6                  373743465034434240424141474440
1411 7                  414643426342485347525153444847
1411 8                  434438465049466358515764556050
1411 9                  445353576153565344575166576253
1411 10                 464357486148544752575248504949
1421 11                 263032292430293844404133293131
1422 12                 283033445123384437394042404135
1422 13                 302224322223252327473225383228
1422 14                 323333354342384437373950474838
1422 15                 343721323925295131454245444437
1422 16                 364338414138404447444539404041
1422 17                 394447333946414049404439353741
1422 18                 434530292030274031393739323638
1422 19                 463645504428423834443946454642
1422 20                 464651484749494040424149424646
;
proc print data = kf;
run;

/*(1)*/
proc means data = kf maxdec = 4;
	var reading punc;
	class grade sex;
run;

/*(2)*/
proc sort data = kf out = kf_grade_sex;
	by grade sex;
proc means data = kf_grade_sex maxdec = 4;
	var reading punc;
	by grade sex;
run;

/*DATA FOR 3 AND 4*/
data K;
	input score;
datalines;
87
65
92
66
58
73
.
82
86
77
96
60
81
.
69
76
80
90
71
;
run;

/*(3)*/
proc means data = K
	MAX MIN MEAN STD NMISS maxdec = 4;
run;
