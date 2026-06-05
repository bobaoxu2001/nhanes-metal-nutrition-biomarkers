# Methodology

## Environmental Metal Exposure, Nutrition, and Cardiometabolic Biomarkers
### NHANES 2017–2018 Cross-Sectional Analysis

---

## 1. Data Source

**National Health and Nutrition Examination Survey (NHANES) 2017–2018 (Cycle J)**

- Conducted by the U.S. Centers for Disease Control and Prevention (CDC) / National Center for Health Statistics (NCHS).
- Nationally representative, multistage probability sample of the U.S. civilian non-institutionalized population.
- Public domain: https://wwwn.cdc.gov/nchs/nhanes/

**Rationale for single-cycle design:** The 2019–March 2020 pre-pandemic NHANES files use a non-standard `_P` suffix and were collected under altered protocols. Using a single 2017–2018 cycle with `WTMEC2YR` weights is the standard NCHS-recommended approach for a two-year cycle analysis.

---

## 2. Data Acquisition

NHANES domain files are downloaded as `.XPT` files directly from the CDC public repository:

```
https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles/
```

- Download method: `curl` with 180-second timeout and 3 retries; fallback to `download.file()`.
- Files are read via `haven::read_xpt()` and cached locally as `.rds` in `data/raw/` (gitignored).
- Raw NHANES files are not bundled in this repository; they are reproducibly re-downloadable via `Rscript R/01_download_data.R`.

**Files used:**

| Domain | File | Key Variables |
|--------|------|---------------|
| Demographics | `DEMO_J` | Age, sex, race/ethnicity, education, PIR, survey design variables |
| Blood metals | `PBCD_J` | Blood lead (`LBXBPB`), cadmium (`LBXBCD`), total mercury (`LBXTHG`) |
| HbA1c | `GHB_J` | Glycated hemoglobin (`LBXGH`) |
| C-reactive protein | `HSCRP_J` | High-sensitivity CRP (`LBXHSCRP`, mg/L → mg/dL) |
| Total cholesterol | `TCHOL_J` | `LBXTC` |
| HDL cholesterol | `HDL_J` | `LBDHDD` |
| Blood pressure readings | `BPX_J` | Systolic/diastolic BP (averaged across up to 3 readings) |
| Blood pressure medications | `BPQ_J` | Self-reported antihypertensive medication |
| Body measures | `BMX_J` | BMI (`BMXBMI`) |
| 24-hour dietary recall (Day 1) | `DR1TOT_J` | Fiber, vitamin C, energy, calcium, iron |
| Smoking | `SMQ_J` | Smoking status |

---

## 3. Data Cleaning and Merging

- All files are merged via left-join on `SEQN` (the unique NHANES participant identifier).
- Merge integrity is verified through an exclusion log saved to `data/processed/exclusion_log.rds`.
- NHANES-coded missing values (e.g., 7777, 9999) are converted to `NA`.
- CRP is converted from mg/L to mg/dL (multiply by 0.1).
- Blood pressure is averaged across repeated readings per participant.

---

## 4. Exclusions (Applied in Sequence)

1. Age < 20 years (pediatric sample excluded; blood metal reference populations differ)
2. Missing MEC examination weight (`WTMEC2YR`)
3. Missing all three blood metal measurements
4. Missing HbA1c

**Final analytic sample: 5,014 participants.**

---

## 5. Variable Definitions

### Exposures

| Variable | Definition | Transformation |
|----------|-----------|----------------|
| Blood lead | `LBXBPB` (µg/dL) | Natural log (right-skewed); quartile categorization for stratified plots |
| Blood cadmium | `LBXBCD` (µg/L) | Natural log |
| Total mercury | `LBXTHG` (µg/L) | Natural log |

### Outcomes

| Variable | Definition |
|----------|-----------|
| HbA1c (continuous) | `LBXGH` (%) — primary outcome |
| Elevated HbA1c | Binary: HbA1c ≥ 5.7% (ADA prediabetes threshold) |

### Effect Modifier

- **Dietary fiber** (`DR1TTFIBE`, g/day): divided into tertiles among the analytic sample.

### Covariates

Age (continuous), sex, race/ethnicity (5-category NHANES coding), education (3-level collapse), poverty-income ratio (PIR, continuous; log-transformed due to skew), BMI, smoking status (never/former/current), dietary variables (energy, vitamin C, calcium, iron), systolic and diastolic blood pressure, antihypertensive medication use, total cholesterol, HDL cholesterol, CRP.

---

## 6. Missing Value Treatment

- Complete-case analysis (missing at random assumed).
- Missingness rates by variable are documented in `data/codebook/missingness_report.csv`.
- Variables with >15% missingness are noted in `docs/variable_dictionary.md`.
- No imputation was performed; this is an acknowledged limitation.

---

## 7. Survey Design

All regression models use `survey::svydesign()` to account for the complex NHANES sampling structure:

```r
svydesign(
  ids     = ~SDMVPSU,
  strata  = ~SDMVSTRA,
  weights = ~WTMEC2YR,
  nest    = TRUE,
  data    = analytic_data
)
```

- `SDMVPSU` — masked primary sampling unit
- `SDMVSTRA` — masked stratum
- `WTMEC2YR` — 2-year MEC examination weight (used as-is for a single cycle; no halving)

---

## 8. Statistical Models

### Linear regression (continuous HbA1c)

Four sequential models:

| Model | Covariates |
|-------|-----------|
| M1 (Unadjusted) | Log blood lead only |
| M2 (Demographic) | + Age, sex, race/ethnicity |
| M3 (Fully adjusted) | + Education, PIR, BMI, smoking, dietary variables, BP, medications, cholesterol, CRP |
| M4 (Interaction) | M3 + log lead × dietary fiber (continuous) |

Implemented via `survey::svyglm(gaussian())`.

### Logistic regression (elevated HbA1c)

Three models (M1–M3 covariates above) using `svyglm(quasibinomial())`.

### Degrees of freedom / confidence intervals

In fully adjusted models, parameter count exceeds the design degrees of freedom (~15 for a single NHANES cycle). A normal approximation (z-test) is used for confidence intervals in M3 and M4, consistent with NCHS guidance for large NHANES samples.

### Sensitivity analyses

Cadmium and mercury substituted for lead as the primary exposure in the fully adjusted model (M3 structure).

---

## 9. Visualization

Seven `ggplot2` + `patchwork` figures:

| Figure | Content |
|--------|---------|
| fig01 | Exposure distributions (histogram + density); rationale for log transformation |
| fig02 | HbA1c distribution |
| fig03 | Lead–HbA1c scatterplot with LOESS smoother |
| fig04 | Forest plot of sequential models (M1–M3 lead coefficients + 95% CI) |
| fig05 | HbA1c by lead quartile (boxplot) |
| fig06 | Lead–HbA1c relationship by dietary fiber tertile (interaction visualization) |
| fig07 | Multi-metal forest plot (sensitivity analysis) |

All figures saved at 300 dpi.

---

## 10. Tables

| Table | Description | Format |
|-------|-------------|--------|
| Table 1 | Overall participant characteristics | DOCX (`gtsummary`) |
| Table 1b | Characteristics by lead quartile | DOCX |
| Table 2 | Linear regression results | DOCX + CSV |
| Table 3 | Logistic regression results | DOCX + CSV |
| Table 4 | Multi-metal sensitivity | DOCX + CSV |

---

## 11. Limitations

- **Cross-sectional design:** No causal inference is possible.
- **Blood metal measurement window:** Blood lead and mercury reflect recent exposure (days to weeks); cadmium reflects cumulative kidney burden. Chronic-exposure effects relevant to long-term glycemia may be missed.
- **Single dietary recall:** Day-1 recall is subject to within-person variability and measurement error.
- **Complete-case analysis:** Missing at random assumed; multiple imputation was not performed.
- **Single cycle:** Restricts sample size and generalizability across NHANES cycles.
- **Residual confounding:** Unmeasured variables (e.g., physical activity, medication adherence) may explain observed associations.

---

## 12. Software

- **R** ≥ 4.1 (developed on 4.1.2)
- Key packages: `tidyverse`, `survey`, `srvyr`, `gtsummary`, `flextable`, `ggplot2`, `patchwork`, `here`, `haven`, `quarto`
- **Quarto** ≥ 1.3 for reproducible report rendering

See `package_setup.R` for the complete package list with installation commands.
