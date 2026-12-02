/* cap input rows for the captured run */
options obs=100;
libname orion ".";
data orion.Employee_Payroll;
 infile datalines dsd; length Employee_Gender $1 Marital_Status $1;
 input Employee_ID Employee_Gender $ Marital_Status $ Salary;
datalines;
120101,M,S,163040
120102,M,O,108255
120103,M,M,87975
120104,F,M,46230
120105,F,S,27110
120106,M,M,26960
;
run;
data orion.Staff;
 infile datalines dsd; length Job_Title $30;
 input Employee_ID Salary Job_Title :$30.;
datalines;
120101,163040,Sales Rep. Manager
120102,108255,Director
120103,87975,Sales Manager
120104,46230,Chief Executive Officer
120105,27110,Sales Rep. I
120106,45000,Sales Manager
120107,310000,Chief Executive Officer
120108,70000,Sales Manager
;
run;
data orion.Employee_Addresses;
 infile datalines dsd; length City $20;
 input Employee_ID City :$20.;
datalines;
120101,Philadelphia
120102,Philadelphia
120103,Miami-Dade
120104,Miami-Dade
120105,San Diego
120106,Philadelphia
;
run;
data orion.Employee_donations;
 infile datalines dsd; length Recipients $50;
 input Employee_ID Recipients :$50. Qtr1 Qtr2 Qtr3 Qtr4;
datalines;
120265,Mitleid International Inc. 90%,25,25,25,25
120267,Cancer Cure Inc. 90%,15,15,15,15
120269,Child Survivors,10,10,10,10
120270,Disaster Assist Inc. 90%,30,.,30,30
120271,Cancer Cure Inc. 90%,,,,
;
run;

