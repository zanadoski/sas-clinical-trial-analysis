# Clinical Trial Analysis — Blood Pressure Drug vs. Placebo (SAS)

A SAS analysis of a randomized clinical trial comparing a blood-pressure medication ("Drug A") against a placebo. Built in SAS Studio (SAS OnDemand for Academics) as part of a hands-on data analytics portfolio, using the kind of `PROC` procedures that are standard in pharmaceutical and clinical research.

## Overview

![Distribution of blood pressure change by treatment group](results_summary.png)

The project analyzes a two-arm randomized trial of 200 patients, half assigned to Drug A and half to placebo, with systolic blood pressure measured at baseline and again at 12 weeks. The analysis answers three questions:

- Does Drug A lower blood pressure more than placebo?
- Is the difference statistically significant?
- How many patients in each group reached a healthy target blood pressure ("responders")?

## Key Findings

- **Drug A lowered systolic blood pressure by an average of 13.1 points, versus 5.0 points for placebo** — roughly a threefold larger reduction.
- **The difference is highly statistically significant** (two-sample t-test: t = -8.32, p < .0001). The 95% confidence interval for the difference in reduction ranges from about 6 to 10 mmHg.
- **60% of Drug A patients reached the responder target (BP < 140) versus 41% on placebo**, a significant difference by chi-square test (p = 0.0072).

Taken together, the results show a clear and statistically significant treatment effect for Drug A on blood pressure reduction.

## Analysis Steps

The SAS program (`clinical_trial_analysis.sas`) runs the following:

- **`PROC IMPORT`** — reads the trial dataset from CSV into a SAS work dataset
- **`PROC PRINT` / `PROC CONTENTS`** — inspects the first records and confirms variable types
- **`PROC MEANS`** — summary statistics (mean, standard deviation, min, max) of blood-pressure change by treatment group
- **`PROC FREQ`** — a cross-tabulation of treatment group by responder status, with a chi-square test
- **`PROC TTEST`** — a two-sample t-test comparing blood-pressure change between the two groups, with accompanying distribution, box, and Q-Q plots

## Tools & Techniques

- **SAS Studio** (SAS OnDemand for Academics, cloud-based)
- Data import and inspection with `PROC IMPORT`, `PROC PRINT`, `PROC CONTENTS`
- Grouped descriptive statistics with `PROC MEANS` and a `CLASS` variable
- Categorical association testing with `PROC FREQ` and the `CHISQ` option
- Two-sample hypothesis testing with `PROC TTEST`, including automatic diagnostic plots

## Data

The dataset (`clinical_trial_data.csv`) is a **synthetic, sample dataset created for demonstration purposes**. It contains 200 patient records with the following fields:

- `PatientID`
- `TreatmentGroup` (Drug A or Placebo)
- `Age`, `Sex`
- `BP_Baseline` — systolic blood pressure at enrollment
- `BP_Week12` — systolic blood pressure at 12 weeks
- `BP_Change` — change from baseline (negative = improvement)
- `Responder` — whether the patient reached BP < 140 (Yes/No)
- `AdverseEvent` — whether a mild adverse event was recorded (Yes/No)

Values are illustrative and generated to demonstrate SAS programming and clinical-analysis skills, not to report real trial results.

## Files

- `README.md` — this file
- `clinical_trial_data.csv` — the dataset used
- `clinical_trial_analysis.sas` — the full SAS program
- `clinical_trial_analysis.pdf` — exported results (tables and plots)
- `results_summary.png` — image of the key results (for quick preview)

## Author

Zana Doski — Master's student in Biostatistics
