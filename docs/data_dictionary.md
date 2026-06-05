# Data Dictionary

## NHANES Metal Nutrition Biomarkers Analysis

> This dictionary documents the variables used in the analytic dataset (`data/processed/analysis_dataset_v2.rds`). NHANES variable names reference the official CDC/NCHS 2017–2018 codebooks at https://wwwn.cdc.gov/nchs/nhanes/. Verify against official documentation before publication.

---

## Survey Design Variables

| Variable | NHANES Name | Description | Notes |
|----------|-------------|-------------|-------|
| `SEQN` | `SEQN` | Unique respondent identifier | Primary merge key across all files |
| `psu` | `SDMVPSU` | Masked primary sampling unit | Use in `svydesign(ids = ~psu)` |
| `strata` | `SDMVSTRA` | Masked stratum | Use in `svydesign(strata = ~strata)` |
| `wt_mec` | `WTMEC2YR` | 2-year MEC examination weight | Use as-is for single 2017–2018 cycle |

---

## Exposure Variables

| Variable | NHANES Name | Source File | Units | Transformation | Notes |
|----------|-------------|-------------|-------|----------------|-------|
| `lead_ugl` | `LBXBPB` | `PBCD_J` | µg/dL | None (raw) | Blood lead concentration |
| `log_lead` | derived | — | log(µg/dL) | `log(LBXBPB)` | Primary exposure in regression models |
| `lead_q` | derived | — | quartile (1–4) | cut to quartiles | Used in Table 1b and fig05 |
| `cadmium_ugl` | `LBXBCD` | `PBCD_J` | µg/L | None (raw) | Blood cadmium concentration |
| `log_cadmium` | derived | — | log(µg/L) | `log(LBXBCD)` | Used in sensitivity analysis (M3) |
| `mercury_ugl` | `LBXTHG` | `PBCD_J` | µg/L | None (raw) | Total blood mercury |
| `log_mercury` | derived | — | log(µg/L) | `log(LBXTHG)` | Used in sensitivity analysis (M3) |

---

## Outcome Variables

| Variable | NHANES Name | Source File | Units | Notes |
|----------|-------------|-------------|-------|-------|
| `hba1c` | `LBXGH` | `GHB_J` | % | Glycated hemoglobin; primary continuous outcome |
| `hba1c_elevated` | derived | — | 0/1 | `hba1c >= 5.7`; ADA prediabetes threshold; binary outcome |

---

## Effect Modifier

| Variable | NHANES Name | Source File | Units | Notes |
|----------|-------------|-------------|-------|-------|
| `fiber_g` | `DR1TTFIBE` | `DR1TOT_J` | g/day | Total dietary fiber from 24-hr recall (Day 1) |
| `fiber_tertile` | derived | — | Low/Med/High | Tertile of `fiber_g` within analytic sample |

---

## Demographic Variables

| Variable | NHANES Name | Source File | Coding | Notes |
|----------|-------------|-------------|--------|-------|
| `age` | `RIDAGEYR` | `DEMO_J` | Years (continuous) | Restricted to ≥20 in analytic sample |
| `sex` | `RIAGENDR` | `DEMO_J` | 1=Male, 2=Female | Recoded to factor |
| `race_eth` | `RIDRETH3` | `DEMO_J` | 1=Mexican Am., 2=Other Hispanic, 3=Non-Hispanic White, 4=Non-Hispanic Black, 6=Non-Hispanic Asian, 7=Other/Multi | 5-category NHANES coding |
| `educ` | `DMDEDUC2` | `DEMO_J` | Collapsed to 3 levels: <HS / HS or equiv. / >HS | Original 5-level; recoded |
| `pir` | `INDFMPIR` | `DEMO_J` | 0–5 ratio (poverty income ratio) | 13% missing; log-transformed in models |

---

## Clinical / Anthropometric Variables

| Variable | NHANES Name | Source File | Units | Notes |
|----------|-------------|-------------|-------|-------|
| `bmi` | `BMXBMI` | `BMX_J` | kg/m² | 1.5% missing |
| `sbp` | `BPXSY1`–`BPXSY3` | `BPX_J` | mmHg | Average of up to 3 readings |
| `dbp` | `BPXDI1`–`BPXDI3` | `BPX_J` | mmHg | Average of up to 3 readings; 5% missing |
| `bp_meds` | `BPQ050A` | `BPQ_J` | 0/1 | Self-reported antihypertensive medication use |
| `total_chol` | `LBXTC` | `TCHOL_J` | mg/dL | 1.7% missing |
| `hdl_chol` | `LBDHDD` | `HDL_J` | mg/dL | 1.7% missing |
| `crp_mgl` | `LBXHSCRP` × 0.1 | `HSCRP_J` | mg/dL | High-sensitivity CRP; 2.2% missing; converted from mg/L |

---

## Behavioral Variables

| Variable | NHANES Name | Source File | Coding | Notes |
|----------|-------------|-------------|--------|-------|
| `smoking` | `SMQ020`, `SMQ040` | `SMQ_J` | Never / Former / Current | Derived from ≥100 cigarette question and current use |

---

## Dietary Variables (24-hour Recall, Day 1)

| Variable | NHANES Name | Source File | Units | Notes |
|----------|-------------|-------------|-------|-------|
| `energy_kcal` | `DR1TKCAL` | `DR1TOT_J` | kcal/day | 9.1% missing (non-reporters) |
| `fiber_g` | `DR1TTFIBE` | `DR1TOT_J` | g/day | 9.1% missing |
| `vitc_mg` | `DR1TVC` | `DR1TOT_J` | mg/day | 9.1% missing |
| `calcium_mg` | `DR1TCALC` | `DR1TOT_J` | mg/day | 9.1% missing |
| `iron_mg` | `DR1TIRON` | `DR1TOT_J` | mg/day | 9.1% missing |

---

## Missingness Summary

Full variable-level missingness rates are in `data/codebook/missingness_report.csv`. Summary of variables with notable missingness in the analytic sample (n=5,014):

| Variable | % Missing |
|----------|-----------|
| `pir` | ~13% |
| `fiber_g` (and other dietary) | ~9.1% |
| `dbp` | ~5% |
| `sbp` | ~4.8% |
| `crp_mgl` | ~2.2% |
| `total_chol`, `hdl_chol` | ~1.7% |
| `bmi` | ~1.5% |

> Verify exact counts against the live dataset or `data/codebook/missingness_report.csv` before publication.

---

## References

- CDC NHANES 2017–2018 documentation: https://wwwn.cdc.gov/nchs/nhanes/continuousnhanes/default.aspx?BeginYear=2017
- NHANES analytic guidelines: https://wwwn.cdc.gov/nchs/nhanes/analyticguidelines.aspx
- Full variable list and coding: `docs/variable_dictionary.md`
