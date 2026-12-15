options obs=100; /* cap input rows for the captured run */
libname source ".";
data source.vital_signs;
 input usubjid $ visid visdesc $ temp hrt sys dia;
 datalines;
P1 1 V1 36.6 70 115 75
P1 2 V2 36.8 72 125 82
P1 3 V3 36.7 68 150 95
P2 1 V1 37.0 80 135 88
P2 2 V2 36.5 76 165 105
P3 1 V1 36.9 66 118 79
P3 2 V2 36.6 71 185 112
P4 1 V1 36.4 64 128 70
P4 2 V2 . . . .
P5 1 V1 36.7 74 142 91
P5 2 V2 36.6 73 138 86
P6 1 V1 36.8 69 110 68
P6 2 V2 36.9 70 122 78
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
 input usubjid $ trtcd $;
 datalines;
P1 1
P2 2
P3 3
P4 1
P5 2
P6 3
;
run;
