/* cap input rows for the captured run */
options obs=100;

/* environment for the extract steps: a work-backed staging library and three small OFAC-style csv files */
libname STG_WTCH (work);
%let allow_invalid=Y;
%let trans_rc=0;
%let ofac_sdn_file=sdn.csv;
%let ofac_add_file=add.csv;
%let ofac_alt_file=alt.csv;

data _null_;
  file "sdn.csv";
  put '36,"AEROCARIBBEAN AIRLINES","-0-","CUBA","-0-","-0-","-0-","-0-","-0-","-0-","Website www.example.com; Linked To: EXAMPLE CO."';
  put '173,"BANCO NACIONAL DE CUBA","-0-","CUBA","-0-","-0-","-0-","-0-","-0-","-0-","-0-"';
  put '306,"DOE, Jane","individual","SDGT","Director","-0-","-0-","-0-","-0-","-0-","DOB 01 Jan 1970; nationality Spain"';
run;
data _null_;
  file "add.csv";
  put '36,129,"Calle 23 No. 64","Havana","Cuba","-0-"';
  put '173,151,"Zanja 123","Havana, Cuba","Cuba","-0-"';
run;
data _null_;
  file "alt.csv";
  put '36,148,"aka","AEROCARIBBEAN","-0-"';
  put '306,200,"aka","DOE, J.","-0-"';
run;
