/* 3. Conditional Processing*/
libname orion ".";
proc sql;
 create table work.staff as
 select Employee_ID, Salary,
   case scan(Job_Title,-1,' ')
     when 'Manager' then 'Manager'
     when 'Director' then 'Director'
     when 'Officer' then 'Executive'
     when 'President' then 'Executive'
   end as Level,
   case 
      when calculated level='Manager' and Salary < 52000  then 'Low'
	  when calculated  level='Manager' and Salary between 52000 and 72000 then 'Medium' 
	  when calculated  level='Manager' and Salary >72000 then 'High'
	  when calculated  level='Director' and Salary < 108000  then 'Low'
	  when calculated  level='Director' and Salary between 108000 and 135000 then 'Medium' 
	  when calculated level='Director' and Salary >135000 then 'High' 
	  when calculated level='Executive' and Salary < 240000  then 'Low'
	  when calculated level='Executive' and Salary between 240000 and 300000 then 'Medium' 
	  when calculated level='Executive' and Salary >300000 then 'High'
   end as Salary_Range
 from orion.Staff
 where calculated level ^=' ';
quit;

proc print data=work.staff;
run;
