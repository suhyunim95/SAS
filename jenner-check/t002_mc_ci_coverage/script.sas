/* #2(b) */ 
%LET N = 20;                             
%LET MC = 1000;                 

/* Simulate samples from N(10,2) */
DATA X1 (KEEP=MCruns x1);
SEED = 83859;
DO MCruns = 1 to &MC;             
   DO i = 1 to &N;                      
      x1 = rand("Normal", 10, 2);                   
      OUTPUT;
   END;
END;

DROP SEED;
RUN;

/* Simulate samples from N(10,4) */
DATA X2 (KEEP=MCruns x2);
SEED = 83860;
DO MCruns = 1 to &MC;             
   DO i = 1 to &N;                      
      x2 = rand("Normal", 10, 4);                   
      OUTPUT;
   END;
END;

DROP SEED;
RUN;

/* Create A with a new column of X1-X2 */
DATA A; MERGE X1 X2;
BY MCruns;
diff=X1-X2;
RUN;

/* Obtain both CIs */
PROC TTEST DATA=A sides=2 alpha=0.05 h0=0;
VAR diff;
RUN;

PROC MEANS DATA=A noprint;
   BY MCruns;
   VAR diff;
   OUTPUT OUT=B MEAN=mean LCLM=min UCLM=max;
RUN;

/* Count how many CIs include parameter */
DATA B; SET B;
   indicator = (min < 0 & max > 0);          
RUN;
 
/* Estimate coverage probability */
PROC MEANS DATA=B NOPRINT;          
VAR indicator;                      
OUTPUT OUT=C MEAN=covprob;           
RUN;

PROC PRINT DATA=C; TITLE 'Estimated coverage probability';
VAR covprob;                      
RUN;

/* #2(c) */ 
%LET N1 = 20; 
%LET N2 = 10;                             
%LET MC = 1000;                 

/* Simulate samples from N(10,2) */
DATA X1 (KEEP=MCruns x1);
SEED = 83859;
DO MCruns = 1 to &MC;             
   DO i = 1 to &N1;                      
      x1 = rand("Normal", 10, 2);                   
      OUTPUT;
   END;
END;

DROP SEED;
RUN;

/* Simulate samples from N(10,2) */
DATA X2 (KEEP=MCruns x2);
SEED = 83860;
DO MCruns = 1 to &MC;             
   DO i = 1 to &N2;                      
      x2 = rand("Normal", 10, 2);                   
      OUTPUT;
   END;
END;

DROP SEED;
RUN;

DATA A; MERGE X1 X2;
BY MCruns;
diff=X1-X2;
RUN;

PROC MEANS DATA=A noprint;
   BY MCruns;
   VAR diff;
   OUTPUT OUT=B MEAN=mean LCLM=min UCLM=max;
RUN;

/* Count how many CIs include parameter */
DATA B; SET B;
   indicator = (min < 0 & max > 0);          
RUN;
 
/* Estimate coverage probability */
PROC MEANS DATA=B NOPRINT;          
VAR indicator;                      
OUTPUT OUT=C MEAN=covprob;           
RUN;

PROC PRINT DATA=C; TITLE 'Estimated coverage probability';
VAR covprob;                      
RUN;

/* #2(d) */ 
%LET N1 = 20; 
%LET N2 = 10;                             
%LET MC = 1000;                 

/* Simulate samples from N(10,2) */
DATA X1 (KEEP=MCruns x1);
SEED = 83859;
DO MCruns = 1 to &MC;             
   DO i = 1 to &N1;                      
      x1 = rand("Normal", 10, 2);                   
      OUTPUT;
   END;
END;

DROP SEED;
RUN;

/* Simulate samples from N(10,4) */
DATA X2 (KEEP=MCruns x2);
SEED = 83860;
DO MCruns = 1 to &MC;             
   DO i = 1 to &N2;                      
      x2 = rand("Normal", 10, 4);                   
      OUTPUT;
   END;
END;

DROP SEED;
RUN;

DATA A; MERGE X1 X2;
BY MCruns;
diff=X1-X2;
RUN;

PROC MEANS DATA=A noprint;
   BY MCruns;
   VAR diff;
   OUTPUT OUT=B MEAN=mean LCLM=min UCLM=max;
RUN;

/* Count how many CIs include parameter */
DATA B; SET B;
   indicator = (min < 0 & max > 0);          
RUN;
 
/* Estimate coverage probability */
PROC MEANS DATA=B NOPRINT;          
VAR indicator;                      
OUTPUT OUT=C MEAN=covprob;           
RUN;

PROC PRINT DATA=C; TITLE 'Estimated coverage probability';
VAR covprob;                      
RUN;

/* #2(e) */
%LET N1 = 10; 
%LET N2 = 20;                             
%LET MC = 1000;                 

/* Simulate samples from N(10,2) */
DATA X1 (KEEP=MCruns x1);
SEED = 83859;
DO MCruns = 1 to &MC;             
   DO i = 1 to &N1;                      
      x1 = rand("Normal", 10, 2);                   
      OUTPUT;
   END;
END;

DROP SEED;
RUN;

/* Simulate samples from N(10,4) */
DATA X2 (KEEP=MCruns x2);
SEED = 83860;
DO MCruns = 1 to &MC;             
   DO i = 1 to &N2;                      
      x2 = rand("Normal", 10, 4);                   
      OUTPUT;
   END;
END;

DROP SEED;
RUN;

DATA A; MERGE X1 X2;
BY MCruns;
diff=X1-X2;
RUN;

PROC MEANS DATA=A noprint;
   BY MCruns;
   VAR diff;
   OUTPUT OUT=B MEAN=mean LCLM=min UCLM=max;
RUN;

/* Count how many CIs include parameter */
DATA B; SET B;
   indicator = (min < 0 & max > 0);          
RUN;
 
/* Estimate coverage probability */
PROC MEANS DATA=B NOPRINT;          
VAR indicator;                      
OUTPUT OUT=C MEAN=covprob;           
RUN;

PROC PRINT DATA=C; TITLE 'Estimated coverage probability';
VAR covprob;                      
RUN;
