/* 6. Subsetting Data Using the ESCAPE Clause*/
libname orion ".";
proc sql;
title '90% Donations to A Single Company';
create table work.Employee_donations as

 select Employee_ID, Recipients 
 from orion.Employee_donations
 where  Recipients like '%Inc. 90/%' escape '/' ;
 quit;

 proc print data=work.Employee_donations;
 run;
title;
