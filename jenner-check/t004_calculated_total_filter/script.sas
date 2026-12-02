/* 5. Subsetting Data*/
libname orion ".";
proc sql;
 title'Donations Exceeding $90.00';
 select Employee_ID, Recipients, sum(Qtr1,Qtr2,Qtr3,Qtr4) as Total
 from orion.Employee_donations
 where calculated Total >90;
quit;
title;
