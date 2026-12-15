options obs=100; /* cap input rows for the captured run */
libname source ".";
data source.physical_exam;
 input usubjid $ visid wgt hgt sex $ @@;
 datalines;
P1 1 70 175 M P1 2 72 . M P1 3 71 . M
P2 1 60 162 F P2 2 2300 . F
P3 1 82 180 M P3 2 80 . M
P4 1 55 158 F P4 2 56 . F
P5 1 90 185 M P5 2 91 . M
P6 1 66 170 F P6 2 64 . F
;
run;
data source.date_of_visit;
 input usubjid $ visid visdt :date9.;
 format visdt date9.;
 datalines;
P1 1 01JAN2019
P1 2 01FEB2019
P1 3 01MAR2019
P2 1 02JAN2019
P2 2 02FEB2019
P3 1 03JAN2019
P3 2 03FEB2019
P4 1 04JAN2019
P4 2 04FEB2019
P5 1 05JAN2019
P5 2 05FEB2019
P6 1 06JAN2019
P6 2 06FEB2019
;
run;
data source.dm_trt;
 input usubjid $ visid trtcd $ sex $;
 datalines;
P1 1 1 M
P2 1 2 F
P3 1 3 M
P4 1 1 F
P5 1 2 M
P6 1 3 F
;
run;
