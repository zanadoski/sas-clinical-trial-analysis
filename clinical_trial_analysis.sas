/* Import the clinical trial dataset */
PROC IMPORT DATAFILE='/home/u64144203/clinical_trial_data.csv'
    OUT=WORK.trial
    DBMS=CSV
    REPLACE;
    GETNAMES=YES;
RUN;

/* Take a first look at the data */
PROC PRINT DATA=WORK.trial (OBS=10);
    TITLE 'First 10 Patients';
RUN;

/* Check the structure - variable names and types */
PROC CONTENTS DATA=WORK.trial;
    TITLE 'Dataset Structure';
RUN;

/* ===== ANALYSIS ===== */

/* 1. Summary statistics of BP change by treatment group */
PROC MEANS DATA=WORK.trial MEAN STD MIN MAX MAXDEC=2;
    CLASS TreatmentGroup;
    VAR BP_Change;
    TITLE 'Blood Pressure Change by Treatment Group';
RUN;

/* 2. Responder rate by treatment group */
PROC FREQ DATA=WORK.trial;
    TABLES TreatmentGroup*Responder / NOROW NOPERCENT CHISQ;
    TITLE 'Responder Rate by Treatment Group';
RUN;

/* 3. Two-sample t-test: does Drug A lower BP more than Placebo? */
PROC TTEST DATA=WORK.trial;
    CLASS TreatmentGroup;
    VAR BP_Change;
    TITLE 'T-Test: BP Change, Drug A vs Placebo';
RUN;