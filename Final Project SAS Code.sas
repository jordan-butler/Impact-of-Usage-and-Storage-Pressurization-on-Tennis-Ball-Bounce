PROC ANOVA DATA=Work.Tennis;
CLASS Play Pressure DaysOpen;
Model Bounce = Play Pressure DaysOpen Play*DaysOpen Pressure*DaysOpen;
MEANS Play Pressure / TUKEY;
RUN;
QUIT;


ods rtf;
ods graphics on;
PROC GLM DATA=Work.Tennis Plots=Diagnostics;
CLASS Play Pressure DaysOpen;
MODEL Bounce = Play Pressure DaysOpen Play*DaysOpen Pressure*DaysOpen;
OUTPUT OUT=Work.Tennis STUDENT=stdresidual;
QUIT;
/**/
ods rtf;
ods graphics on;
Data Work.Tennis;
set Work.Tennis;
delimiter='_';
GroupID = catx(delimiter,Play,Pressure); *List all CLASS variables;
RUN;
/**/
Proc GLM Data=Work.Tennis Plots=Diagnostics;
Class GroupID;
Model Bounce = GroupID;
MEANS GroupID / hovtest=BF;
RUN;
QUIT;


