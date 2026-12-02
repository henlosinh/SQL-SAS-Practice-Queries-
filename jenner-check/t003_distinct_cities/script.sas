/* 4. Eliminating Duplicates */
libname orion ".";
proc sql;
 title'Cities Where Employees Live';
 select distinct city
 from orion.Employee_Addresses;
quit;
title;
