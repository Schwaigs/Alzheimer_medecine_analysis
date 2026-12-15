options obs=100; /* cap input rows for the captured run */
libname source ".";
data source.mmse_result;
 length usubjid $7 visid $2 visdesc $4;
 input usubjid $ visid $ visdesc $ mmsed1 $ mmsed2 $ mmsed3 $ mmsed5 $ mmsed6 $ mmsed7 $ mmsed8 $ mmsed9 $ mmsed10 $ mmses1-mmses3 mmses5-mmses10;
 datalines;
P1 1 V1 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 1 2 0 3 3 1 0 0 0
P1 10 V10 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 3 2 0 1 2 2 1 0 2
P1 20 V20 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 1 0 2 2 1 1 2 2 2
P2 1 V1 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 0 2 3 1 1 1 3 2 0
P2 10 V10 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 2 0 2 2 1 3 3 2 3
P2 21 V21 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 3 1 1 2 2 0 0 0 3
P3 1 V1 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 2 3 2 1 1 0 3 1 3
P3 10 V10 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 2 1 2 3 2 1 2 0 0
P3 17 V17 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 1 2 1 0 2 1 2 3 0
P4 1 V1 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 0 2 0 2 2 0 2 2 2
P4 10 V10 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 1 3 0 2 1 3 2 1 2
P4 20 V20 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 3 1 2 0 2 0 3 1 2
P5 1 V1 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 2 2 0 3 1 3 1 0 0
P5 10 V10 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 0 0 1 1 0 3 1 2 0
P5 21 V21 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 0 2 3 1 3 1 1 3 3
P6 1 V1 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 3 0 1 3 3 1 3 1 3
P6 10 V10 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 1 0 0 2 2 1 1 1 3
P6 20 V20 Q1 Q2 Q3 Q5 Q6 Q7 Q8 Q9 Q10 2 1 2 0 2 0 3 0 3
;
run;
data source.treatment_assignment;
 length usubjid $7;
 input usubjid $ visid trtcd $ trtdesc $;
 datalines;
P1 1 1 Faible
P2 1 2 Forte
P3 1 3 Placebo
P4 1 1 Faible
P5 1 2 Forte
P6 1 3 Placebo
;
run;
data source.dm_trt;
 length usubjid $7;
 input usubjid $ sex $ age_today ed_group trtdesc $;
 datalines;
P1 M 66 1 Faible
P2 F 72 2 Forte
P3 M 83 1 Placebo
P4 F 78 2 Faible
P5 M 69 1 Forte
P6 F 85 2 Placebo
;
run;
