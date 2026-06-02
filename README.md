# Predicting School Attendance-Benchmark Achievement — Logistic Regression (R)

A statistical modelling project in **R** using **logistic regression** to predict
whether a NSW school meets an attendance benchmark, based on socio-educational
advantage, remoteness and sector — reporting odds ratios for a non-technical audience.

> **Tooling:** R · `glm()` logistic regression · odds ratios · classification accuracy.

## Research question
Which factors predict whether a school meets the attendance benchmark, and how
strong is each effect?

## Method
Binary logistic regression (`glm`, binomial family) of benchmark achievement on
ICSEA, remoteness and sector — reporting coefficients, p-values, **odds ratios
with 95% confidence intervals**, and in-sample classification accuracy.

## Key results
- **ICSEA (socio-educational advantage) is the dominant predictor** (p < 0.001):
  higher-advantage schools are far more likely to meet the benchmark.
- **Remoteness significantly lowers the odds** — remote schools are least likely
  to meet the benchmark.
- Sector is not a significant predictor once advantage and remoteness are controlled.

### What this means for decision-makers
Attendance support should be targeted at lower-ICSEA and remote schools, where
the modelled odds of meeting the benchmark are lowest.

## Files
```
├── README.md
├── analysis.R          # logistic regression + odds ratios + read-out
├── generate_data.R
├── data/school_attendance.csv
└── figures/01_probability_curve.png
```

## How to run
```r
Rscript generate_data.R
Rscript analysis.R
```

## About the data
Simulated, illustrative only; calibrated to NSW school patterns (ICSEA, remoteness,
attendance). Not official statistics.

## Tools & techniques
R · logistic regression (`glm`) · odds-ratio interpretation · confidence intervals ·
classification accuracy · plain-language policy read-out.
