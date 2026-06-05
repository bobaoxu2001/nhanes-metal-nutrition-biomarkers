# Project Summary

## Environmental Metal Exposure, Nutrition, and Cardiometabolic Biomarkers

**Allen Xu · NYU · ax2183@nyu.edu**

---

### What This Project Is

A reproducible cross-sectional analysis of NHANES 2017–2018 data examining whether blood concentrations of lead, cadmium, and mercury are associated with glycated hemoglobin (HbA1c) among U.S. adults, and whether dietary fiber intake modifies these associations.

The project spans the full data science workflow: programmatic data acquisition from a federal database, multi-file merging and harmonization, feature engineering, survey-weighted statistical modeling, effect-modification analysis, publication-quality visualization, and a self-contained Quarto research report.

---

### Key Findings

- **Analytic sample:** 5,014 U.S. adults aged ≥20 with complete blood metal and HbA1c measurements from NHANES 2017–2018.
- **Primary result:** Log blood lead was inversely associated with HbA1c in fully adjusted survey-weighted models (β = −0.21, 95% CI: −0.28, −0.15), compared with a small, non-significant unadjusted association.
- **Interpretation:** The direction reversal between unadjusted and adjusted models suggests substantial confounding by demographic and socioeconomic factors — consistent with the environmental epidemiology literature on the complex relationship between lead exposure and glycemic biomarkers. This is treated as an adjusted statistical association, not evidence of a protective effect.
- **Fiber interaction:** Dietary fiber tertile was tested as an effect modifier of the lead–HbA1c association; survey-weighted stratified results are available in `outputs/tables/stratified_lead_hba1c_by_fiber_svy.csv`.

---

### Why It Matters

NHANES is the largest nationally representative cross-sectional health survey in the United States. Analyzing NHANES data requires handling complex survey sampling design (PSUs, strata, weights) — a skill directly relevant to public health research, epidemiology, and government or healthcare data analysis roles.

The project demonstrates that I can independently structure a research-quality analysis pipeline from raw federal data through a polished, reproducible report.

---

### Skills Demonstrated

- Programmatic federal database download (CDC NHANES XPT files via `curl` + `haven`)
- Complex survey design analysis (`survey::svydesign`, weighted regression)
- Multi-file merging and harmonization (11 NHANES domain files on `SEQN`)
- Feature engineering: log transforms, quartile categorization, binary thresholds, interaction terms
- Sequential covariate adjustment strategy
- Publication-quality Table 1 with `gtsummary`
- Survey-weighted linear and logistic regression
- Effect-modification analysis
- `ggplot2` + `patchwork` visualization (7 figures, 300 dpi)
- Quarto reproducible research report (HTML + PDF)
- Pre-analysis plan, variable dictionary, and methods documentation

---

### Repository

[github.com/bobaoxu2001/nhanes-metal-nutrition-biomarkers](https://github.com/bobaoxu2001/nhanes-metal-nutrition-biomarkers)

**One-command reproduction:** `Rscript run_all.R`

---

### Status

Portfolio-ready · Analysis complete · Report rendered · Fully reproducible from public data
