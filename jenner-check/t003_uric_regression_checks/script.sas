/* #1 */
FILENAME data "data.csv";

DATA C;
INFILE data DSD FIRSTOBS=2;
INPUT URIC DIA HDL CHOLES TRIG ALCO;
RUN;

/* Fit a full model for predicting uric acid levels using all other explanatory variables. */
PROC REG DATA=C; 
MODEL URIC=DIA HDL CHOLES TRIG ALCO;
RUN;

/* Find the best model(s) using adjusted R square criterion. */
PROC REG DATA=C; 
MODEL URIC=DIA HDL CHOLES TRIG ALCO / SELECTION=ADJRSQ RSQUARE SSE MSE CP; /* selection is based on Adj R^2 */
RUN;

PROC REG DATA=C; 
MODEL URIC=DIA CHOLES TRIG ALCO;
RUN;

/* Check all assumptions upon the best model chosen */
/* 1. Linearity test: Lack of fit test */
PROC REG DATA=C;
MODEL URIC=DIA CHOLES TRIG ALCO / LACKFIT;
OUTPUT OUT=D RSTUDENT=R PREDICTED=P; 
RUN; 
/* H0: There is no lack of fit. The model is linear.
   p-value = 0.8994 > 0.05  
   We accept H0 and conclude that there is no lack of fit and the model is linear. */

